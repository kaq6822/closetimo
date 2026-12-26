// 006 — 여러 옷에 걸친 이벤트 조회(실제 Isar).

import 'dart:io';

import 'package:closetimo/data/models/wear_event.dart';
import 'package:closetimo/data/repositories/wear_history_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_plus/isar_plus.dart';

import '../support/isar_plus_test_support.dart';

void main() {
  setUpAll(initializeIsarPlusForTests);

  test('경계 시각을 포함해 그 뒤의 이벤트만 옷과 무관하게 돌려준다', () async {
    final dir = Directory.systemTemp.createTempSync('wear_history_test');
    final isar = Isar.open(
      schemas: [WearEventSchema],
      directory: dir.path,
      name: 'wear_history',
      inspector: false,
    );
    addTearDown(() {
      isar.close(deleteFromDisk: true);
      dir.deleteSync(recursive: true);
    });
    final since = DateTime(2026, 12, 21);
    isar.write((i) {
      i.wearEvents.putAll([
        for (final (id, itemId, at) in [
          (1, 1, since.subtract(const Duration(microseconds: 1))),
          (2, 1, since),
          (3, 2, DateTime(2026, 12, 26, 9)),
        ])
          WearEvent(itemId: itemId, kind: EventKind.wear, occurredAt: at)
            ..id = id,
      ]);
    });
    final found = await IsarWearHistoryRepository(
      isar: isar,
    ).eventsSince(since);
    expect({for (final e in found) e.id}, {2, 3});
  });
}
