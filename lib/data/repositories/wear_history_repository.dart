// contracts/repositories.md §3a — 여러 옷에 걸친 착용·세탁 이벤트 조회(006).

import 'package:isar_plus/isar_plus.dart';

import '../models/wear_event.dart';

abstract interface class WearHistoryRepository {
  /// [since] 이후(포함) 이벤트. 순서는 보장하지 않는다.
  Future<List<WearEvent>> eventsSince(DateTime since);
}

class IsarWearHistoryRepository implements WearHistoryRepository {
  IsarWearHistoryRepository({required Isar isar}) : _isar = isar;

  final Isar _isar;

  @override
  Future<List<WearEvent>> eventsSince(DateTime since) async =>
      _isar.wearEvents.where().occurredAtGreaterThanOrEqualTo(since).findAll();
}
