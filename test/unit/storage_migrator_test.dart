import 'dart:io';

import 'package:closetimo/core/utils/clock.dart';
import 'package:closetimo/data/migrations/storage_migrator.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/item_filter.dart';
import 'package:closetimo/data/models/storage_metadata.dart';
import 'package:closetimo/data/models/user_preferences.dart';
import 'package:closetimo/data/models/wear_event.dart';
import 'package:closetimo_legacy_isar/closetimo_legacy_isar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_plus/isar_plus.dart';

import '../support/isar_plus_test_support.dart';
import '../support/storage_v1_item_fixture.dart';

class _FixedClock implements Clock {
  const _FixedClock(this.value);

  final DateTime value;

  @override
  DateTime now() => value;
}

void main() {
  final migratedAt = _FixedClock(DateTime.utc(2026, 7, 25, 12));

  setUpAll(() async {
    await initializeIsarPlusForTests();
    await LegacyStore.initializeForTests();
  });

  late Directory directory;
  late Isar newStore;

  setUp(() {
    directory = Directory.systemTemp.createTempSync('closetimo_migration_test');
    newStore = Isar.open(
      schemas: [
        ItemSchema,
        WearEventSchema,
        UserPreferencesSchema,
        StorageMetadataSchema,
      ],
      directory: directory.path,
      name: 'closetimo_plus_test',
      inspector: false,
    );
  });

  tearDown(() {
    if (newStore.isOpen) {
      newStore.close(deleteFromDisk: true);
    }
    if (directory.existsSync()) {
      directory.deleteSync(recursive: true);
    }
  });

  test('실제 Isar 3 데이터를 모든 값과 ID를 보존해 한 번만 이전한다', () async {
    final createdAt = DateTime.utc(2025, 1, 2, 3, 4);
    final wornAt = DateTime.utc(2026, 7, 1, 9);
    final washedAt = DateTime.utc(2026, 6, 20, 10);
    final purchasedAt = DateTime.utc(2024, 12, 31);
    final launchedAt = DateTime.utc(2025, 4, 1);
    final snapshot = LegacySnapshot(
      items: [
        LegacyItemData(
          id: 41,
          name: '리넨 재킷',
          brand: 'Closetimo',
          categoryIndex: Category.outer.index,
          careMethodIndex: CareMethod.dryClean.index,
          statusIndex: ItemStatus.dirty.index,
          washCycle: 4,
          wearSinceWash: 5,
          totalWears: 12,
          lastWornAt: wornAt,
          lastWashedAt: washedAt,
          purchasedAt: purchasedAt,
          inLaundry: true,
          imagePath: 'items/41.jpg',
          fallbackColor: 0xFF123456,
          createdAt: createdAt,
        ),
        LegacyItemData(
          id: 99,
          name: '흰 셔츠',
          categoryIndex: Category.top.index,
          careMethodIndex: CareMethod.machine.index,
          statusIndex: ItemStatus.clean.index,
          washCycle: 2,
          wearSinceWash: 0,
          totalWears: 1,
          inLaundry: false,
          fallbackColor: 0xFFE5E4DC,
          createdAt: createdAt.add(const Duration(days: 1)),
        ),
      ],
      events: [
        LegacyWearEventData(
          id: 301,
          itemId: 41,
          kindIndex: EventKind.wear.index,
          occurredAt: wornAt,
          note: '저녁 약속',
        ),
        LegacyWearEventData(
          id: 302,
          itemId: 41,
          kindIndex: EventKind.wash.index,
          occurredAt: washedAt,
        ),
      ],
      preferences: LegacyPreferencesData(
        id: 0,
        notifWash: false,
        notifWeekly: true,
        notifUnworn: true,
        accent: 'rose',
        lastTab: 'laundry',
        firstLaunchedAt: launchedAt,
      ),
    );
    await LegacyStore.writeFixture(directory.path, snapshot);

    const migrator = StorageMigrator();
    final first = await migrator.migrateIfNeeded(
      newStore: newStore,
      directory: directory.path,
      clock: migratedAt,
    );
    final second = await migrator.migrateIfNeeded(
      newStore: newStore,
      directory: directory.path,
      clock: migratedAt,
    );

    expect(first.source, MigrationSource.legacyV3);
    expect(first.itemCount, 2);
    expect(first.eventCount, 2);
    expect(second.source, MigrationSource.alreadyMigrated);
    expect(newStore.items.count(), 2);
    expect(newStore.wearEvents.count(), 2);

    final item = newStore.items.get(41)!;
    expect(item.name, '리넨 재킷');
    expect(item.brand, 'Closetimo');
    expect(item.category, Category.outer);
    expect(item.careMethod, CareMethod.dryClean);
    expect(item.status, ItemStatus.dirty);
    expect(item.washCycle, 4);
    expect(item.wearSinceWash, 5);
    expect(item.totalWears, 12);
    expect(item.lastWornAt?.toUtc(), wornAt);
    expect(item.lastWashedAt?.toUtc(), washedAt);
    expect(item.purchasedAt?.toUtc(), purchasedAt);
    expect(item.inLaundry, isTrue);
    expect(item.imagePath, 'items/41.jpg');
    expect(item.fallbackColor, 0xFF123456);
    expect(item.createdAt.toUtc(), createdAt);

    final event = newStore.wearEvents.get(301)!;
    expect(event.itemId, 41);
    expect(event.kind, EventKind.wear);
    expect(event.occurredAt.toUtc(), wornAt);
    expect(event.note, '저녁 약속');

    final preferences = newStore.userPreferences.get(
      UserPreferences.singletonId,
    )!;
    // 006 — 알림을 보내지 않던 때의 켜짐 값은 옮기지 않는다.
    expect(preferences.notifWash, isFalse);
    expect(preferences.notifWeekly, isFalse);
    expect(preferences.notifUnworn, isFalse);
    expect(preferences.accent, 'rose');
    expect(preferences.lastTab, 'laundry');
    expect(preferences.firstLaunchedAt?.toUtc(), launchedAt);

    final metadata = newStore.storageMetadatas.get(
      StorageMetadata.singletonId,
    )!;
    expect(metadata.storageVersion, StorageMetadata.currentStorageVersion);
    expect(metadata.source, StorageSource.legacyV3);
    expect(metadata.legacyItemCount, 2);
    expect(metadata.legacyEventCount, 2);
    expect(metadata.migratedAt.toUtc(), migratedAt.value);
    expect(LegacyStore.exists(directory.path), isTrue);
  });

  test('legacy 파일이 없으면 기본 설정과 fresh 표식을 만든다', () async {
    final result = await const StorageMigrator().migrateIfNeeded(
      newStore: newStore,
      directory: directory.path,
      clock: migratedAt,
    );

    expect(result.source, MigrationSource.fresh);
    expect(newStore.items.count(), 0);
    expect(newStore.wearEvents.count(), 0);
    final preferences = newStore.userPreferences.get(
      UserPreferences.singletonId,
    )!;
    expect(preferences.firstLaunchedAt?.toUtc(), migratedAt.value);
    expect(
      newStore.storageMetadatas.get(StorageMetadata.singletonId)!.source,
      StorageSource.fresh,
    );
  });

  test('잘못된 관계는 부분 기록 없이 실패하고 올바른 snapshot으로 재시도한다', () async {
    final invalid = LegacySnapshot(
      items: const [],
      events: [
        LegacyWearEventData(
          id: 1,
          itemId: 404,
          kindIndex: EventKind.wear.index,
          occurredAt: migratedAt.value,
        ),
      ],
    );
    final invalidMigrator = StorageMigrator(
      readLegacySnapshot: (_) async => invalid,
    );

    await expectLater(
      invalidMigrator.migrateIfNeeded(
        newStore: newStore,
        directory: directory.path,
        clock: migratedAt,
      ),
      throwsStateError,
    );
    expect(newStore.items.count(), 0);
    expect(newStore.wearEvents.count(), 0);
    expect(newStore.storageMetadatas.get(StorageMetadata.singletonId), isNull);

    final valid = LegacySnapshot(
      items: [
        LegacyItemData(
          id: 404,
          name: '복구된 옷',
          categoryIndex: Category.etc.index,
          careMethodIndex: CareMethod.handWash.index,
          statusIndex: ItemStatus.clean.index,
          washCycle: 1,
          wearSinceWash: 0,
          totalWears: 0,
          inLaundry: false,
          fallbackColor: 0,
          createdAt: migratedAt.value,
        ),
      ],
      events: invalid.events,
    );
    final retried =
        await StorageMigrator(
          readLegacySnapshot: (_) async => valid,
        ).migrateIfNeeded(
          newStore: newStore,
          directory: directory.path,
          clock: migratedAt,
        );

    expect(retried.source, MigrationSource.legacyV3);
    expect(newStore.items.get(404), isNotNull);
    expect(newStore.wearEvents.get(1)!.itemId, 404);
  });

  test('legacy 운동복은 상의·하의로 추정하지 않고 미분류+용도 운동으로 이전한다(#41)', () async {
    final snapshot = LegacySnapshot(
      items: [
        LegacyItemData(
          id: 7,
          name: '러닝 티셔츠',
          categoryIndex: 7, // v3 시절 Category.activewear
          careMethodIndex: CareMethod.machine.index,
          statusIndex: ItemStatus.dirty.index,
          washCycle: 2,
          wearSinceWash: 2,
          totalWears: 6,
          inLaundry: false,
          fallbackColor: 0,
          createdAt: migratedAt.value,
        ),
      ],
      events: const [],
    );
    final result =
        await StorageMigrator(
          readLegacySnapshot: (_) async => snapshot,
        ).migrateIfNeeded(
          newStore: newStore,
          directory: directory.path,
          clock: migratedAt,
        );

    expect(result.source, MigrationSource.legacyV3);
    final item = newStore.items.get(7)!;
    expect(item.category, Category.uncategorized);
    expect(item.purposes, [ItemPurpose.sport]);
    expect(item.careMode, CareMode.wearCycle);
    expect(item.careMethod, CareMethod.machine);
    expect(item.status, ItemStatus.dirty);
    expect(item.wearSinceWash, 2);
    expect(
      newStore.storageMetadatas
          .get(StorageMetadata.singletonId)!
          .storageVersion,
      StorageMetadata.currentStorageVersion,
    );
  });

  test('저장소 v2 → v3은 켜짐으로 저장된 알림을 끄고 나머지 설정은 보존한다(006)', () async {
    newStore.write((isar) {
      isar.userPreferences.put(
        UserPreferences(
          notifWash: true,
          notifWeekly: true,
          notifUnworn: true,
          accent: 'rose',
          lastTab: '/laundry',
          onDeviceAi: true,
          notifMinutes: 540,
        ),
      );
      isar.storageMetadatas.put(
        StorageMetadata(
          storageVersion: 2,
          migratedAt: migratedAt.value,
          legacyItemCount: 0,
          legacyEventCount: 0,
          source: StorageSource.fresh,
        ),
      );
    });
    Future<MigrationResult> migrate() =>
        const StorageMigrator().migrateIfNeeded(
          newStore: newStore,
          directory: directory.path,
          clock: migratedAt,
        );
    UserPreferences prefs() =>
        newStore.userPreferences.get(UserPreferences.singletonId)!;

    expect((await migrate()).source, MigrationSource.upgraded);
    expect(prefs().notifWash, isFalse);
    expect(prefs().notifWeekly, isFalse);
    expect(prefs().notifUnworn, isFalse);
    expect(prefs().accent, 'rose');
    expect(prefs().lastTab, '/laundry');
    expect(prefs().onDeviceAi, isTrue);
    expect(prefs().notifMinutes, 540);

    // 그 뒤에 사용자가 켠 값은 다음 실행에서 지우지 않는다.
    newStore.write(
      (isar) => isar.userPreferences.put(prefs()..notifWash = true),
    );
    expect((await migrate()).source, MigrationSource.alreadyMigrated);
    expect(prefs().notifWash, isTrue);
  });

  group('저장소 v1 → v2 업그레이드(#41·#45)', () {
    // 이전 앱(v1 스키마)이 디스크에 쓴 저장소를 재현한 뒤 현재 스키마로 다시 연다.
    Isar openV1(String name) => Isar.open(
      schemas: [
        ItemV1Schema,
        WearEventSchema,
        UserPreferencesSchema,
        StorageMetadataSchema,
      ],
      directory: directory.path,
      name: name,
      inspector: false,
    );

    Isar openCurrent(String name) => Isar.open(
      schemas: [
        ItemSchema,
        WearEventSchema,
        UserPreferencesSchema,
        StorageMetadataSchema,
      ],
      directory: directory.path,
      name: name,
      inspector: false,
    );

    test('구 데이터를 읽어 운동복만 옮기고 나머지 값·카운터·상태를 보존한다', () async {
      const name = 'closetimo_v1_fixture';
      final createdAt = DateTime.utc(2026, 3, 1);
      final v1 = openV1(name);
      v1.write((isar) {
        isar.itemsV1.putAll([
          ItemV1(
            name: '요가 레깅스',
            category: Category.activewear,
            careMethod: CareMethod.handWash,
            status: ItemStatus.dirty,
            washCycle: 2,
            wearSinceWash: 3,
            totalWears: 9,
            inLaundry: true,
            createdAt: createdAt,
          )..id = 1,
          ItemV1(
            name: '울 코트',
            category: Category.outer,
            careMethod: CareMethod.dryClean,
            washCycle: 10,
            wearSinceWash: 4,
            totalWears: 4,
            createdAt: createdAt,
          )..id = 2,
          ItemV1(
            name: '스니커즈',
            category: Category.shoes,
            washCycle: 5,
            createdAt: createdAt,
          )..id = 3,
        ]);
        isar.storageMetadatas.put(
          StorageMetadata(
            storageVersion: 1,
            migratedAt: createdAt,
            legacyItemCount: 0,
            legacyEventCount: 0,
            source: StorageSource.fresh,
          ),
        );
      });
      v1.close();

      final store = openCurrent(name);
      addTearDown(() {
        if (store.isOpen) store.close(deleteFromDisk: true);
      });

      // 업그레이드 전에도 새 필드 없이 안전하게 읽힌다(기본값).
      final before = store.items.get(2)!;
      expect(before.careMode, CareMode.wearCycle);
      expect(before.purposes, isEmpty);
      expect(before.careMethod, CareMethod.dryClean);

      const migrator = StorageMigrator();
      final first = await migrator.migrateIfNeeded(
        newStore: store,
        directory: directory.path,
        clock: migratedAt,
      );
      final second = await migrator.migrateIfNeeded(
        newStore: store,
        directory: directory.path,
        clock: migratedAt,
      );

      expect(first.source, MigrationSource.upgraded);
      expect(first.itemCount, 3);
      expect(second.source, MigrationSource.alreadyMigrated);
      expect(
        store.storageMetadatas.get(StorageMetadata.singletonId)!.storageVersion,
        StorageMetadata.currentStorageVersion,
      );

      final yoga = store.items.get(1)!;
      expect(yoga.name, '요가 레깅스');
      expect(yoga.category, Category.uncategorized);
      expect(yoga.purposes, [ItemPurpose.sport]);
      expect(yoga.careMethod, CareMethod.handWash);
      expect(yoga.careMode, CareMode.wearCycle);
      expect(yoga.status, ItemStatus.dirty);
      expect(yoga.wearSinceWash, 3);
      expect(yoga.totalWears, 9);
      expect(yoga.inLaundry, isTrue);

      final coat = store.items.get(2)!;
      expect(coat.category, Category.outer);
      expect(coat.purposes, isEmpty);
      expect(coat.wearSinceWash, 4);

      final shoes = store.items.get(3)!;
      expect(shoes.category, Category.shoes);
      expect(shoes.careMethod, CareMethod.machine);
    });

    test('보관(#44)·태그(#46) 필드가 없는 구 데이터는 활성·태그 없음으로 읽히고 버전을 올리지 않는다', () async {
      const name = 'closetimo_v1_archive_fixture';
      final createdAt = DateTime.utc(2026, 3, 1);
      final v1 = openV1(name);
      v1.write((isar) {
        isar.itemsV1.putAll([
          ItemV1(
            name: '린넨 셔츠',
            category: Category.top,
            washCycle: 3,
            wearSinceWash: 1,
            totalWears: 6,
            inLaundry: true,
            createdAt: createdAt,
          )..id = 1,
        ]);
        isar.storageMetadatas.put(
          StorageMetadata(
            storageVersion: StorageMetadata.currentStorageVersion,
            migratedAt: createdAt,
            legacyItemCount: 0,
            legacyEventCount: 0,
            source: StorageSource.fresh,
          ),
        );
      });
      v1.close();

      final store = openCurrent(name);
      addTearDown(() {
        if (store.isOpen) store.close(deleteFromDisk: true);
      });

      final shirt = store.items.get(1)!;
      expect(shirt.archivedAt, isNull);
      expect(shirt.archiveReason, ArchiveReason.unspecified);
      // #46 — 태그 필드가 없던 구 데이터는 빈 태그로 읽히고 태그 축이 빈
      // 필터·종류 필터에 그대로 포함된다(속성 없이도 불이익 없음).
      expect(shirt.tags, isEmpty);
      expect(
        const ItemFilter(categories: {Category.top}).matches(shirt),
        isTrue,
      );
      expect(const ItemFilter(tags: {'여름'}).matches(shirt), isFalse);
      // 005 — 구조화 속성·배경 제거본이 없던 구 데이터는 빈 값으로 읽힌다(SC-505).
      expect(shirt.subType, isNull);
      expect(shirt.colors, isEmpty);
      expect(shirt.seasons, isEmpty);
      expect(shirt.material, isNull);
      expect(shirt.pattern, isNull);
      expect(shirt.cutoutPath, isNull);
      expect(shirt.displayImagePath, shirt.imagePath);
      // 이번 계절 조건에는 계절을 정하지 않은 옷으로 포함된다.
      expect(const ItemFilter(season: Season.summer).matches(shirt), isTrue);
      expect(shirt.isArchived, isFalse);
      expect(shirt.inLaundry, isTrue);
      expect(shirt.totalWears, 6);
      // 기본 필터(활성만)에 그대로 포함된다.
      expect(const ItemFilter().matches(shirt), isTrue);

      // 추가식 필드라 업그레이드 단계 없이 그대로 유지된다.
      final result = await const StorageMigrator().migrateIfNeeded(
        newStore: store,
        directory: directory.path,
        clock: migratedAt,
      );
      expect(result.source, MigrationSource.alreadyMigrated);
      expect(store.items.get(1)!.archivedAt, isNull);
    });
  });
}
