// 002 리뷰 후속 — 실제 Isar 인스턴스로 IsarItemRepository.update/delete를 검증한다.
// item_edit_delete_test.dart는 의사코드를 미러링한 fake를 쓰므로, 이번에 새로
// 도입된 Isar 쿼리 경로(`itemIdEqualTo().idProperty().findAll()` + `deleteAll`)와
// `write` 원자성은 실행 검증되지 않았다. lib/data/AGENTS.md 규칙("repository
// 로직 변경 시 in-memory Isar 인스턴스로 검증")에 따라 실제 Isar로 cascade·재평가·
// 사진 파일 처리를 직접 확인한다.

import 'dart:io';

import 'package:closetimo/core/persistence/image_store.dart';
import 'package:closetimo/core/utils/clock.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/item_attributes.dart';
import 'package:closetimo/data/models/item_patch.dart';
import 'package:closetimo/data/models/user_preferences.dart';
import 'package:closetimo/data/models/wear_event.dart';
import 'package:closetimo/data/repositories/isar_item_repository.dart';
import 'package:closetimo/features/add_item/new_item_draft.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_plus/isar_plus.dart';

import '../support/isar_plus_test_support.dart';

class _FixedClock implements Clock {
  const _FixedClock();
  @override
  DateTime now() => _fixedNow;
}

/// 테스트 전역 고정 시각. update/delete는 시각을 기록하지 않으므로 시드 전용이다.
final _fixedNow = DateTime(2026, 7, 1);

void main() {
  setUpAll(() async {
    await initializeIsarPlusForTests();
  });

  late Directory tmpDir;
  late Isar isar;
  late ImageStore imageStore;
  late IsarItemRepository repo;

  setUp(() async {
    tmpDir = Directory.systemTemp.createTempSync('closetimo_isar_test');
    isar = Isar.open(
      schemas: [ItemSchema, WearEventSchema, UserPreferencesSchema],
      directory: tmpDir.path,
      inspector: false,
    );
    // 사진 파일은 tmpDir을 sandbox 루트로 오버라이드해 path_provider 없이 검증한다.
    imageStore = ImageStore(overrideRoot: tmpDir);
    repo = IsarItemRepository(
      isar: isar,
      imageStore: imageStore,
      clock: const _FixedClock(),
    );
  });

  tearDown(() async {
    isar.close(deleteFromDisk: true);
    if (tmpDir.existsSync()) tmpDir.deleteSync(recursive: true);
  });

  Future<int> seedItem({
    String name = '코트',
    int washCycle = 5,
    int wearSinceWash = 0,
    int totalWears = 0,
    ItemStatus status = ItemStatus.clean,
    String? imagePath,
    DateTime? lastWornAt,
  }) async {
    final item = Item(
      name: name,
      category: Category.outer,
      washCycle: washCycle,
      createdAt: _fixedNow,
      status: status,
      wearSinceWash: wearSinceWash,
      totalWears: totalWears,
      imagePath: imagePath,
    )..lastWornAt = lastWornAt;
    final id = isar.items.autoIncrement();
    item.id = id;
    isar.write((isar) => isar.items.put(item));
    return id;
  }

  Future<int> seedEvent(int itemId, EventKind kind) async {
    final event = WearEvent(itemId: itemId, kind: kind, occurredAt: _fixedNow)
      ..id = isar.wearEvents.autoIncrement();
    isar.write((isar) => isar.wearEvents.put(event));
    return event.id;
  }

  group('IsarItemRepository.update (real Isar)', () {
    test('스칼라 갱신 + 파생 필드 보존 + status 재평가(하향→dirty)', () async {
      final id = await seedItem(washCycle: 10, wearSinceWash: 4, totalWears: 9);
      await repo.update(
        id,
        ItemPatch(
          name: '겨울 코트',
          brand: 'ZARA',
          category: Category.top,
          careMethod: CareMethod.handWash,
          washCycle: 3, // wearSinceWash(4) >= 3 → dirty
          careMode: CareMode.wearCycle,
          purposes: const [],
          purchasedAt: DateTime(2025, 3, 14),
        ),
      );

      final saved = isar.items.get(id)!;
      expect(saved.name, '겨울 코트');
      expect(saved.brand, 'ZARA');
      expect(saved.category, Category.top);
      expect(saved.careMethod, CareMethod.handWash);
      expect(saved.washCycle, 3);
      expect(saved.purchasedAt, DateTime(2025, 3, 14));
      // 재평가
      expect(saved.status, ItemStatus.dirty);
      // 파생 필드 보존
      expect(saved.wearSinceWash, 4);
      expect(saved.totalWears, 9);
    });

    test('세탁 주기 상향 → dirty에서 clean으로 복귀', () async {
      final id = await seedItem(
        washCycle: 5,
        wearSinceWash: 5,
        status: ItemStatus.dirty,
      );
      await repo.update(id, _basePatch(washCycle: 8));

      expect(isar.items.get(id)!.status, ItemStatus.clean);
    });

    test('빈 명칭은 ArgumentError로 거부하고 DB를 변경하지 않는다', () async {
      final id = await seedItem(name: '원본');
      await expectLater(
        repo.update(id, _basePatch(name: '   ')),
        throwsArgumentError,
      );
      expect(isar.items.get(id)!.name, '원본');
    });

    test('미존재 id는 조용히 무시한다(no-op)', () async {
      await repo.update(999, _basePatch());
      expect(isar.items.count(), 0);
    });

    test('사진 교체: sandbox 파일이 생성되고 imagePath가 갱신된다', () async {
      final id = await seedItem();
      final src = File('${tmpDir.path}/source.jpg')
        ..writeAsBytesSync([1, 2, 3]);

      await repo.update(id, _basePatch(newPhoto: src));

      final saved = isar.items.get(id)!;
      expect(saved.imagePath, 'items/$id.jpg');
      expect(File('${tmpDir.path}/$id.jpg').existsSync(), isTrue);
    });

    test('사진 제거: 기존 파일이 삭제되고 imagePath=null', () async {
      final id = await seedItem(imagePath: 'items/1.jpg');
      final file = File('${tmpDir.path}/1.jpg')..writeAsBytesSync([9]);
      expect(file.existsSync(), isTrue);

      await repo.update(id, _basePatch(removePhoto: true));

      expect(isar.items.get(id)!.imagePath, isNull);
      expect(file.existsSync(), isFalse); // best-effort 삭제가 실제로 수행됨
    });

    test(
      '사진 유지(newPhoto=null, removePhoto=false): imagePath 불변 + 파일 조작 없음',
      () async {
        final id = await seedItem(imagePath: 'items/1.jpg');
        final file = File('${tmpDir.path}/1.jpg')..writeAsBytesSync([9]);

        await repo.update(id, _basePatch());

        expect(isar.items.get(id)!.imagePath, 'items/1.jpg');
        expect(file.existsSync(), isTrue); // 기존 파일이 그대로 남아있음
      },
    );

    test('빈 브랜드는 null로 정규화한다', () async {
      final id = await seedItem();
      isar.write((isar) {
        final item = isar.items.get(id)!..brand = '기존';
        isar.items.put(item);
      });

      await repo.update(id, _basePatch(brand: '  '));

      expect(isar.items.get(id)!.brand, isNull);
    });

    test('washCycle <= 0은 1로 클램프한다', () async {
      final id = await seedItem(washCycle: 5);

      await repo.update(id, _basePatch(washCycle: 0));

      expect(isar.items.get(id)!.washCycle, 1);
    });
  });

  group('005 구조화 속성·배경 제거본 (real Isar)', () {
    File photo(String name) =>
        File('${tmpDir.path}/src_$name')..writeAsBytesSync([1, 2, 3, 4]);

    test('등록 시 속성을 정규화하고 이름을 비우면 자동 이름을 쓴다', () async {
      final id = await repo.create(
        const NewItemDraft(
          category: Category.top,
          subType: 'knit',
          colors: ['black', 'black', 'nope', 'white'],
          seasons: [Season.winter, Season.autumn],
          material: 'wool',
          pattern: 'zebra',
        ).forCreate(const AttributeTexts()),
      );
      final item = isar.items.get(id)!;
      expect(item.name, '검정 니트');
      expect(item.subType, 'knit');
      expect(item.colors, ['black', 'white']);
      expect(item.seasons, [Season.autumn, Season.winter]);
      expect(item.material, 'wool');
      expect(item.pattern, isNull);
    });

    test('배경 제거본은 원본 사진이 있을 때만 저장한다', () async {
      final withPhoto = await repo.create(
        NewItemDraft(
          name: 'a',
          tempPhoto: photo('a.jpg'),
          tempCutout: photo('a.png'),
        ),
      );
      expect(
        isar.items.get(withPhoto)!.cutoutPath,
        'items/${withPhoto}_cutout.png',
      );
      expect(
        File('${tmpDir.path}/${withPhoto}_cutout.png').existsSync(),
        isTrue,
      );

      final noPhoto = await repo.create(
        NewItemDraft(name: 'b', tempCutout: photo('b.png')),
      );
      expect(isar.items.get(noPhoto)!.cutoutPath, isNull);
    });

    test('배경 제거본 임시 파일이 사라졌어도 등록·수정은 원본만으로 성공한다', () async {
      final missing = File('${tmpDir.path}/gone_cutout.png');
      final id = await repo.create(
        NewItemDraft(name: 'm', tempPhoto: photo('m.jpg'), tempCutout: missing),
      );
      final item = isar.items.get(id)!;
      expect(item.imagePath, 'items/$id.jpg');
      expect(item.cutoutPath, isNull);

      // 기존 제거본이 있는 옷에 새 사진 + 사라진 제거본 → 원본만 바뀌고 옛 제거본은 지운다.
      final other = await repo.create(
        NewItemDraft(
          name: 'n',
          tempPhoto: photo('n.jpg'),
          tempCutout: photo('n.png'),
        ),
      );
      await repo.update(
        other,
        _basePatch(newPhoto: photo('n2.jpg')).copyWith(newCutout: missing),
      );
      expect(isar.items.get(other)!.cutoutPath, isNull);
      expect(File('${tmpDir.path}/${other}_cutout.png').existsSync(), isFalse);
    });

    test('종류를 바꾸면 맞지 않는 세부 종류가 지워진다(속성 미전달)', () async {
      final id = await repo.create(
        const NewItemDraft(name: '니트', category: Category.top, subType: 'knit'),
      );
      await repo.update(id, _basePatch(category: Category.bottom));
      expect(isar.items.get(id)!.subType, isNull);
    });

    test('속성 전체 교체와 유지', () async {
      final id = await repo.create(
        const NewItemDraft(
          name: '셔츠',
          category: Category.top,
          subType: 'shirt',
          colors: ['white'],
        ),
      );
      await repo.update(id, _basePatch(category: Category.top));
      expect(isar.items.get(id)!.colors, ['white'], reason: 'null이면 유지');

      await repo.update(
        id,
        _basePatch(
          category: Category.top,
        ).copyWith(attributes: const ItemAttributeValues(colors: ['navy'])),
      );
      final item = isar.items.get(id)!;
      expect(item.colors, ['navy']);
      expect(item.subType, isNull, reason: '전체 교체');
    });

    test('배경 제거본만 지우기·사진 교체·사진 제거·옷 삭제 시 파일을 정리한다', () async {
      final id = await repo.create(
        NewItemDraft(
          name: 'c',
          tempPhoto: photo('c.jpg'),
          tempCutout: photo('c.png'),
        ),
      );
      final cutoutFile = File('${tmpDir.path}/${id}_cutout.png');

      await repo.update(id, _basePatch().copyWith(removeCutout: true));
      expect(isar.items.get(id)!.cutoutPath, isNull);
      expect(isar.items.get(id)!.imagePath, isNotNull);
      expect(cutoutFile.existsSync(), isFalse);

      // 기존 사진에 배경 제거본만 새로 붙인다.
      await repo.update(id, _basePatch().copyWith(newCutout: photo('c2.png')));
      expect(isar.items.get(id)!.cutoutPath, 'items/${id}_cutout.png');
      expect(cutoutFile.existsSync(), isTrue);

      // 새 사진 + 새 제거본은 함께 바뀐다.
      await repo.update(
        id,
        _basePatch(
          newPhoto: photo('d.jpg'),
        ).copyWith(newCutout: photo('d.png')),
      );
      expect(isar.items.get(id)!.cutoutPath, 'items/${id}_cutout.png');

      // 새 사진만 오면 이전 제거본은 맞지 않으므로 지운다.
      await repo.update(id, _basePatch(newPhoto: photo('e.jpg')));
      expect(isar.items.get(id)!.cutoutPath, isNull);
      expect(cutoutFile.existsSync(), isFalse);

      // 사진을 지우면 제거본을 붙일 수 없다.
      await repo.update(
        id,
        _basePatch(removePhoto: true).copyWith(newCutout: photo('f.png')),
      );
      expect(isar.items.get(id)!.cutoutPath, isNull);
      expect(isar.items.get(id)!.imagePath, isNull);

      final other = await repo.create(
        NewItemDraft(
          name: 'g',
          tempPhoto: photo('g.jpg'),
          tempCutout: photo('g.png'),
        ),
      );
      await repo.delete(other);
      expect(File('${tmpDir.path}/${other}_cutout.png').existsSync(), isFalse);
    });
  });

  group('IsarItemRepository.delete (real Isar)', () {
    test(
      'SC-004: Item + 연관 WearEvent(wear·wash) 전량 cascade, 타 옷은 잔존',
      () async {
        final target = await seedItem(name: '삭제될 코트');
        final other = await seedItem(name: '남는 셔츠');
        await seedEvent(target, EventKind.wear);
        await seedEvent(target, EventKind.wash);
        await seedEvent(other, EventKind.wear);

        await repo.delete(target);

        // 대상 Item 제거
        expect(isar.items.get(target), isNull);
        // 대상의 이벤트 전량 제거(실제 itemIdEqualTo 쿼리 경로 검증)
        final targetEvents = isar.wearEvents
            .where()
            .itemIdEqualTo(target)
            .findAll();
        expect(targetEvents, isEmpty);
        // 타 옷과 그 이벤트는 온전히 잔존
        expect(isar.items.get(other), isNotNull);
        final otherEvents = isar.wearEvents
            .where()
            .itemIdEqualTo(other)
            .findAll();
        expect(otherEvents, hasLength(1));
      },
    );

    test('FR-011: 이미지 파일도 함께 제거된다', () async {
      final id = await seedItem(imagePath: 'items/1.jpg');
      final file = File('${tmpDir.path}/1.jpg')..writeAsBytesSync([7]);

      await repo.delete(id);

      expect(isar.items.get(id), isNull);
      expect(file.existsSync(), isFalse);
    });

    test('미존재 id는 조용히 무시한다(no-op)', () async {
      final survivor = await seedItem(name: '생존자');
      await seedEvent(survivor, EventKind.wear);

      await repo.delete(999);

      expect(isar.items.count(), 1);
      expect(isar.wearEvents.count(), 1);
    });
  });
}

ItemPatch _basePatch({
  String name = '수정 코트',
  String? brand,
  Category category = Category.outer,
  CareMethod careMethod = CareMethod.machine,
  int washCycle = 5,
  CareMode careMode = CareMode.wearCycle,
  List<ItemPurpose> purposes = const [],
  DateTime? purchasedAt,
  File? newPhoto,
  bool removePhoto = false,
}) => ItemPatch(
  name: name,
  brand: brand,
  category: category,
  careMethod: careMethod,
  washCycle: washCycle,
  careMode: careMode,
  purposes: purposes,
  purchasedAt: purchasedAt,
  newPhoto: newPhoto,
  removePhoto: removePhoto,
);
