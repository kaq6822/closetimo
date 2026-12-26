// #40 — 백업 codec: 필드 목록 가드, 왕복, 손상·버전 케이스.

import 'dart:convert';
import 'dart:io';

import 'package:closetimo/data/backup/backup_codec.dart';
import 'package:closetimo/data/backup/backup_format.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/user_preferences.dart';
import 'package:closetimo/data/models/wear_event.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_plus/isar_plus.dart';

/// Isar 생성 스키마의 속성 이름(+ id). 생성 스키마가 유일한 진실 원천이므로
/// protected 멤버지만 가드 목적으로 읽는다.
Set<String> _schemaFields(IsarGeneratedSchema generated) {
  // ignore: invalid_use_of_protected_member
  final schema = generated.schema;
  return {schema.idName!, for (final p in schema.properties) p.name};
}

Item _fullItem() => Item(
  name: '울 코트',
  brand: 'ZARA',
  category: Category.outer,
  careMethod: CareMethod.dryClean,
  careMode: CareMode.manual,
  purposes: const [ItemPurpose.sport],
  // manual 관리 옷의 파생 상태는 항상 clean이다(복원 시 다시 계산된다).
  status: ItemStatus.clean,
  washCycle: 3,
  wearSinceWash: 4,
  totalWears: 9,
  lastWornAt: DateTime(2026, 10, 10, 8, 30),
  lastWashedAt: DateTime(2026, 9, 1),
  purchasedAt: DateTime(2025, 12, 24),
  // 보관한 옷은 바구니에 둘 수 없다(복원 시 해제되므로 왕복 비교에서 false).
  inLaundry: false,
  imagePath: 'items/7.jpg',
  fallbackColor: 0xFF123456,
  createdAt: DateTime(2025, 12, 25, 10),
  archivedAt: DateTime(2026, 10, 12),
  archiveReason: ArchiveReason.seasonal,
  tags: const ['검정', '여름'],
  subType: 'coat',
  colors: const ['camel', 'black'],
  seasons: const [Season.autumn, Season.winter],
  material: 'wool',
  pattern: 'solid',
  cutoutPath: 'items/7_cutout.png',
)..id = 7;

BackupPayload _payload() => BackupPayload(
  createdAt: DateTime(2026, 10, 17, 9, 30),
  items: [_fullItem()],
  imageRefs: {7: BackupFormat.imageRef(7)},
  cutoutRefs: {7: BackupFormat.cutoutRef(7)},
  wearEvents: [
    WearEvent(
      itemId: 7,
      kind: EventKind.wear,
      occurredAt: DateTime(2026, 10, 10, 8, 30),
      note: '출근',
    )..id = 3,
    WearEvent(itemId: 7, kind: EventKind.wash, occurredAt: DateTime(2026, 9, 1))
      ..id = 4,
  ],
  preferences: UserPreferences(
    notifWash: false,
    notifWeekly: true,
    notifUnworn: true,
    accent: 'ink',
    lastTab: '/wardrobe',
    firstLaunchedAt: DateTime(2025, 4, 1),
    removeBackground: false,
    onDeviceAi: true,
    notifMinutes: 7 * 60 + 30,
  ),
);

/// JSON 문자열을 한 번 거쳐 실제 파일과 같은 형태로 만든다.
Map<String, Object?> _json(BackupPayload p) =>
    jsonDecode(jsonEncode(BackupCodec.encode(p))) as Map<String, Object?>;

void main() {
  group('필드 목록 가드 — 모델에 필드가 추가되면 실패해 codec 갱신을 강제한다', () {
    test('Item', () {
      expect(BackupCodec.itemModelFields, _schemaFields(ItemSchema));
      final keys = BackupCodec.encodeItem(_fullItem()).keys.toSet();
      expect(keys, {
        ...BackupCodec.itemModelFields.difference({'imagePath', 'cutoutPath'}),
        'image',
        'cutoutImage',
      });
    });

    test('WearEvent', () {
      expect(BackupCodec.wearEventModelFields, _schemaFields(WearEventSchema));
      final e = WearEvent(
        itemId: 1,
        kind: EventKind.wear,
        occurredAt: DateTime(2026),
      );
      expect(
        BackupCodec.encodeWearEvent(e).keys.toSet(),
        BackupCodec.wearEventModelFields,
      );
    });

    test('UserPreferences', () {
      expect(
        BackupCodec.preferencesModelFields,
        _schemaFields(UserPreferencesSchema),
      );
      expect(
        BackupCodec.encodePreferences(UserPreferences()).keys.toSet(),
        BackupCodec.preferencesModelFields.difference({'id'}),
      );
    });
  });

  test('왕복 시 모든 필드와 참조가 보존되고 사진은 아카이브 상대 참조로만 기록된다', () {
    final json = _json(_payload());
    final itemJson = (json['items']! as List).single as Map<String, Object?>;
    expect(itemJson['image'], 'images/7.jpg');
    expect(itemJson.containsKey('imagePath'), isFalse);
    expect(itemJson['category'], 'outer', reason: 'enum은 이름으로 저장');

    final decoded = BackupCodec.decode(json);
    expect(decoded.formatVersion, BackupFormat.currentVersion);
    expect(decoded.createdAt, DateTime(2026, 10, 17, 9, 30));
    expect(decoded.imageRefs, {7: 'images/7.jpg'});

    final a = _fullItem();
    final b = decoded.items.single;
    expect(b.imagePath, isNull, reason: '기기 경로는 복원 시 새로 정한다');
    expect(decoded.cutoutRefs, {7: 'images/7_cutout.png'});
    expect(b.cutoutPath, isNull, reason: '배경 제거본 경로도 복원 시 새로 정한다');
    expect(
      BackupCodec.encodeItem(
        b,
        imageRef: 'images/7.jpg',
        cutoutRef: 'images/7_cutout.png',
      ),
      BackupCodec.encodeItem(
        a,
        imageRef: 'images/7.jpg',
        cutoutRef: 'images/7_cutout.png',
      ),
    );

    expect(decoded.wearEvents.map(BackupCodec.encodeWearEvent).toList(), [
      for (final e in _payload().wearEvents) BackupCodec.encodeWearEvent(e),
    ]);
    expect(
      BackupCodec.encodePreferences(decoded.preferences!),
      BackupCodec.encodePreferences(_payload().preferences!),
    );
  });

  test('설정 행이 없던 백업은 preferences null로 왕복한다', () {
    final p = BackupPayload(
      createdAt: DateTime(2026),
      items: const [],
      imageRefs: const {},
      wearEvents: const [],
      preferences: null,
    );
    expect(BackupCodec.decode(_json(p)).preferences, isNull);
  });

  group('시각은 UTC 순간으로 왕복한다 (리뷰 #50)', () {
    test('인코딩은 Z 접미 UTC 문자열이다', () {
      final json = _json(_payload());
      final item = (json['items']! as List).single as Map<String, Object?>;
      expect(json['createdAt'], endsWith('Z'));
      expect(item['lastWornAt'], endsWith('Z'));
      expect(item['archivedAt'], endsWith('Z'));
      final event = (json['wearEvents']! as List).first as Map<String, Object?>;
      expect(event['occurredAt'], endsWith('Z'));
    });

    test('다른 시간대에서 만든 백업도 같은 순간으로 복원된다', () {
      final json = _json(_payload());
      final item = (json['items']! as List).single as Map<String, Object?>;
      // KST(+9) 기기에서 2026-10-10 08:30(로컬)에 입은 기록 = 23:30Z(전날).
      item['lastWornAt'] = '2026-10-09T23:30:00.000Z';
      final decoded = BackupCodec.decode(json).items.single;
      expect(
        decoded.lastWornAt!.isAtSameMomentAs(DateTime.utc(2026, 10, 9, 23, 30)),
        isTrue,
      );
    });
  });

  group('복원 값 정규화', () {
    Map<String, Object?> item(Map<String, Object?> j) =>
        (j['items']! as List).first as Map<String, Object?>;

    test('태그는 앱 규칙(공백 정리·20자·대소문자 중복)으로 정규화한다', () {
      final json = _json(_payload());
      item(json)['tags'] = [' 여름 ', 'Black', 'black', '', 'x' * 30];
      final tags = BackupCodec.decode(json).items.single.tags;
      expect(tags, ['여름', 'Black', 'x' * 20]);
    });

    test('status는 저장된 값 대신 카운터·관리 방식으로 다시 계산한다', () {
      final json = _json(_payload());
      item(json)['careMode'] = CareMode.wearCycle.name;
      item(json)['wearSinceWash'] = 3;
      item(json)['washCycle'] = 3;
      item(json)['status'] = ItemStatus.clean.name;
      expect(BackupCodec.decode(json).items.single.status, ItemStatus.dirty);

      item(json)['wearSinceWash'] = 1;
      item(json)['status'] = ItemStatus.dirty.name;
      expect(BackupCodec.decode(json).items.single.status, ItemStatus.clean);

      item(json)['careMode'] = CareMode.manual.name;
      item(json)['wearSinceWash'] = 9;
      item(json)['status'] = ItemStatus.dirty.name;
      expect(BackupCodec.decode(json).items.single.status, ItemStatus.clean);
    });

    test('중복된 용도는 한 번만 복원한다', () {
      final json = _json(_payload());
      item(json)['purposes'] = [ItemPurpose.sport.name, ItemPurpose.sport.name];
      expect(BackupCodec.decode(json).items.single.purposes, [
        ItemPurpose.sport,
      ]);
    });

    test('보관하지 않은 옷의 바구니 값은 그대로 복원한다', () {
      final json = _json(_payload());
      item(json)['archivedAt'] = null;
      item(json)['inLaundry'] = true;
      expect(BackupCodec.decode(json).items.single.inLaundry, isTrue);
    });

    test('보관한 옷의 바구니 값은 해제한다', () {
      final json = _json(_payload());
      item(json)['archivedAt'] = '2026-10-01T00:00:00.000';
      item(json)['inLaundry'] = true;
      final decoded = BackupCodec.decode(json).items.single;
      expect(decoded.isArchived, isTrue);
      expect(decoded.inLaundry, isFalse);
    });
  });

  group('손상 케이스는 BackupFormatException', () {
    void expectFormatError(void Function(Map<String, Object?> json) mutate) {
      final json = _json(_payload());
      mutate(json);
      expect(
        () => BackupCodec.decode(json),
        throwsA(isA<BackupFormatException>()),
      );
    }

    Map<String, Object?> item(Map<String, Object?> j) =>
        (j['items']! as List).first as Map<String, Object?>;
    Map<String, Object?> event(Map<String, Object?> j) =>
        (j['wearEvents']! as List).first as Map<String, Object?>;

    test('범위 밖 fallbackColor', () {
      expectFormatError((j) => item(j)['fallbackColor'] = 0x1FFFFFFFF);
      expectFormatError((j) => item(j)['fallbackColor'] = -1);
    });
    test('루트가 객체가 아님', () {
      expect(
        () => BackupCodec.decode([1, 2]),
        throwsA(isA<BackupFormatException>()),
      );
    });
    test('format 식별자 불일치', () => expectFormatError((j) => j['format'] = 'x'));
    test('필수 키 누락', () => expectFormatError((j) => item(j).remove('name')));
    test('타입 불일치', () => expectFormatError((j) => item(j)['washCycle'] = '3'));
    test('알 수 없는 enum 이름', () {
      expectFormatError((j) => item(j)['category'] = 'spaceSuit');
    });
    test('잘못된 날짜', () => expectFormatError((j) => item(j)['createdAt'] = 'x'));
    test('빈 이름', () => expectFormatError((j) => item(j)['name'] = '  '));
    test('세탁 주기 0', () => expectFormatError((j) => item(j)['washCycle'] = 0));
    test('옷 id 중복', () {
      expectFormatError((j) => (j['items']! as List).add(item(j)));
    });
    test('기록 id 중복', () {
      expectFormatError((j) => (j['wearEvents']! as List).add(event(j)));
    });
    test('없는 옷을 가리키는 기록(참조 무결성)', () {
      expectFormatError((j) => event(j)['itemId'] = 999);
    });
    test('사진 참조가 아카이브 상대 경로 규칙과 다름', () {
      expectFormatError((j) => item(j)['image'] = '/var/mobile/7.jpg');
    });
  });

  group('버전', () {
    test('앱보다 새로운 formatVersion은 거부', () {
      final json = _json(_payload())
        ..['formatVersion'] = BackupFormat.currentVersion + 1;
      expect(
        () => BackupCodec.decode(json),
        throwsA(
          isA<BackupVersionException>().having(
            (e) => e.isNewer,
            'isNewer',
            true,
          ),
        ),
      );
    });
    test('1 미만 formatVersion은 거부', () {
      final json = _json(_payload())..['formatVersion'] = 0;
      expect(
        () => BackupCodec.decode(json),
        throwsA(isA<BackupVersionException>()),
      );
    });
  });

  test('ENOSPC 파일 오류는 저장 공간 부족으로 분류한다', () {
    expect(
      classifyFileSystemError(
        const FileSystemException('write', '/x', OSError('No space', 28)),
      ),
      isA<BackupStorageFullException>(),
    );
    expect(
      classifyFileSystemError(
        const FileSystemException('write', '/x', OSError('Denied', 13)),
      ),
      isA<BackupIoException>(),
    );
  });

  group('005 — 형식 v2 속성·배경 제거본', () {
    test('v1 백업은 새 필드를 기본값으로 읽는다', () {
      final json = _json(_payload());
      json['formatVersion'] = 1;
      final itemJson = (json['items']! as List).single as Map<String, Object?>;
      for (final key in const [
        'subType',
        'colors',
        'seasons',
        'material',
        'pattern',
        'cutoutImage',
      ]) {
        itemJson.remove(key);
      }
      final prefs = json['preferences']! as Map<String, Object?>;
      prefs
        ..remove('removeBackground')
        ..remove('onDeviceAi')
        ..remove('notifMinutes');

      final decoded = BackupCodec.decode(json);
      final item = decoded.items.single;
      expect(decoded.formatVersion, 1);
      expect(item.subType, isNull);
      expect(item.colors, isEmpty);
      expect(item.seasons, isEmpty);
      expect(item.material, isNull);
      expect(item.pattern, isNull);
      expect(decoded.cutoutRefs, isEmpty);
      expect(decoded.preferences!.removeBackground, isTrue);
      expect(decoded.preferences!.onDeviceAi, isFalse);
    });

    test('v2 백업은 알림 시간을 기본값(오후 8시)으로 읽는다 (006)', () {
      final json = _json(_payload());
      json['formatVersion'] = 2;
      (json['preferences']! as Map<String, Object?>).remove('notifMinutes');
      final prefs = BackupCodec.decode(json).preferences!;
      expect(prefs.notifMinutes, 20 * 60);
      // 알림을 보내지 않던 때의 켜짐 값은 되살리지 않는다.
      expect(prefs.notifWeekly || prefs.notifUnworn, isFalse);
      expect(prefs.onDeviceAi, isTrue);
    });

    test('범위를 벗어난 알림 시간은 손상으로 거부한다 (006)', () {
      for (final minutes in [-1, 24 * 60]) {
        final json = _json(_payload());
        (json['preferences']! as Map<String, Object?>)['notifMinutes'] =
            minutes;
        expect(
          () => BackupCodec.decode(json),
          throwsA(isA<BackupFormatException>()),
        );
      }
    });

    test('v2에서 키가 빠지면 손상으로 거부한다', () {
      final json = _json(_payload());
      ((json['items']! as List).single as Map<String, Object?>).remove(
        'colors',
      );
      expect(
        () => BackupCodec.decode(json),
        throwsA(isA<BackupFormatException>()),
      );
    });

    test('손으로 편집한 속성은 카탈로그 규칙으로 정리한다', () {
      final json = _json(_payload());
      final itemJson = (json['items']! as List).single as Map<String, Object?>;
      itemJson['subType'] = 'jeans'; // 아우터에 맞지 않는 세부 종류
      itemJson['colors'] = ['black', 'black', 'neon', 'red', 'navy', 'white'];
      itemJson['seasons'] = ['winter', 'spring', 'winter'];
      itemJson['material'] = 'unobtainium';
      final item = BackupCodec.decode(json).items.single;
      expect(item.subType, isNull);
      expect(item.colors, ['black', 'red', 'navy']);
      expect(item.seasons, [Season.spring, Season.winter]);
      expect(item.material, isNull);
      expect(item.pattern, 'solid');
    });

    test('원본 사진 없는 배경 제거본 참조는 버리고, 잘못된 참조는 거부한다', () {
      final json = _json(_payload());
      final itemJson = (json['items']! as List).single as Map<String, Object?>;
      itemJson['image'] = null;
      expect(BackupCodec.decode(json).cutoutRefs, isEmpty);

      final bad = _json(_payload());
      ((bad['items']! as List).single as Map<String, Object?>)['cutoutImage'] =
          'images/../7.png';
      expect(
        () => BackupCodec.decode(bad),
        throwsA(isA<BackupFormatException>()),
      );
    });
  });
}
