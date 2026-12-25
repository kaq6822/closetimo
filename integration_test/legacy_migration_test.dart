// 기기에서 legacy Isar 3 네이티브 코어가 로드되고 기존 데이터가 이전되는지 검증한다.
//
// 새로 설치한 앱은 legacy 코어를 열지 않으므로 다른 E2E로는 확인되지 않는다.
// iOS는 IsarLegacy.framework, Android는 libisar.so를 실제로 사용한다.
// 테스트 자체는 임시 디렉토리만 쓴다. 다만 flutter drive는 끝날 때 앱을 삭제하므로
// --keep-app-running을 붙인다. 그래도 실제 옷장 데이터가 있는 기기에서는 실행하지 않는다.
//
// 실행:
//   flutter drive --keep-app-running --driver=test_driver/integration_test.dart \
//     --target=integration_test/legacy_migration_test.dart -d <device-id>

import 'dart:io';

import 'package:closetimo/core/utils/clock.dart';
import 'package:closetimo/data/migrations/storage_migrator.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/storage_metadata.dart';
import 'package:closetimo/data/models/user_preferences.dart';
import 'package:closetimo/data/models/wear_event.dart';
import 'package:closetimo_legacy_isar/closetimo_legacy_isar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:isar_plus/isar_plus.dart';

class _FixedClock implements Clock {
  const _FixedClock(this.value);

  final DateTime value;

  @override
  DateTime now() => value;
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // integration_test 바인딩은 testWidgets의 결과만 driver에 보고한다. test()로 선언하면
  // 실패해도 flutter drive가 성공으로 끝난다.
  testWidgets('Isar 3 저장소를 기기의 legacy 코어로 읽어 새 저장소로 이전한다', (tester) async {
    await tester.runAsync(_verifyMigration);
  });
}

Future<void> _verifyMigration() async {
  final directory = Directory.systemTemp.createTempSync('legacy_migration');
  addTearDown(() => directory.deleteSync(recursive: true));
  final at = DateTime.utc(2026, 7, 1, 9);

  await LegacyStore.writeFixture(
    directory.path,
    LegacySnapshot(
      items: [
        LegacyItemData(
          id: 41,
          name: '리넨 재킷',
          categoryIndex: Category.outer.index,
          careMethodIndex: CareMethod.dryClean.index,
          statusIndex: ItemStatus.dirty.index,
          washCycle: 4,
          wearSinceWash: 5,
          totalWears: 12,
          lastWornAt: at,
          inLaundry: true,
          fallbackColor: 0xFF123456,
          createdAt: at,
        ),
      ],
      events: [
        LegacyWearEventData(
          id: 301,
          itemId: 41,
          kindIndex: EventKind.wear.index,
          occurredAt: at,
        ),
      ],
      preferences: null,
    ),
  );

  final store = Isar.open(
    schemas: [
      ItemSchema,
      WearEventSchema,
      UserPreferencesSchema,
      StorageMetadataSchema,
    ],
    directory: directory.path,
    name: 'legacy_migration_test',
    inspector: false,
  );
  addTearDown(() => store.close());

  final result = await const StorageMigrator().migrateIfNeeded(
    newStore: store,
    directory: directory.path,
    clock: _FixedClock(at),
  );

  expect(result.source, MigrationSource.legacyV3);
  expect(result.itemCount, 1);
  expect(result.eventCount, 1);
  final item = store.items.get(41)!;
  expect(item.name, '리넨 재킷');
  expect(item.totalWears, 12);
  expect(item.inLaundry, isTrue);
  expect(store.wearEvents.get(301)!.itemId, 41);
}
