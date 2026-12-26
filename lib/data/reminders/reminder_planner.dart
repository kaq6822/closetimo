// 006 — 지금 데이터로 다음에 보낼 알림을 정하는 순수 로직(FR-604~607·609).
//
// 착용·세탁 기록은 앱을 열어야 바뀌므로, 앱을 열거나 기록이 바뀔 때마다 다시 계산하면
// 예약해 둔 문구가 실제 데이터와 어긋나지 않는다.

import '../../core/notifications/reminder_notifier.dart';
import '../models/item.dart';
import '../models/user_preferences.dart';
import '../models/wear_event.dart';

/// 이 일수 이상 입지 않으면 "오래 입지 않은 옷"으로 센다(FR-606).
const int unwornReminderDays = 60;

/// [now]보다 뒤인 첫 알림 시각.
DateTime nextReminderTime(DateTime now, int minutes) {
  final today = _at(now.year, now.month, now.day, minutes);
  return today.isAfter(now)
      ? today
      : _at(now.year, now.month, now.day + 1, minutes);
}

/// [now]보다 뒤인 첫 일요일 알림 시각.
DateTime nextSundayReminder(DateTime now, int minutes) {
  final first = nextReminderTime(now, minutes);
  final days = DateTime.sunday - first.weekday;
  return _at(first.year, first.month, first.day + days, minutes);
}

/// [now]보다 뒤인 첫 "매달 첫 토요일" 알림 시각.
DateTime nextFirstSaturdayReminder(DateTime now, int minutes) {
  DateTime inMonth(int month) {
    final first = DateTime(now.year, month);
    final day = 1 + (DateTime.saturday - first.weekday) % 7;
    return _at(first.year, first.month, day, minutes);
  }

  final current = inMonth(now.month);
  return current.isAfter(now) ? current : inMonth(now.month + 1);
}

DateTime _at(int year, int month, int day, int minutes) =>
    DateTime(year, month, day, minutes ~/ 60, minutes % 60);

/// 켜진 알림마다 다음 1건을 만든다. 조건에 맞지 않는 알림은 뺀다.
List<Reminder> planReminders({
  required UserPreferences prefs,
  required List<Item> items,
  required List<WearEvent> events,
  required DateTime now,
}) {
  final active = [
    for (final i in items)
      if (!i.isArchived) i,
  ];
  if (active.isEmpty) return const [];
  return [
    if (prefs.notifWash) ?_laundry(active, now, prefs.notifMinutes),
    if (prefs.notifWeekly) _weekly(active, events, now, prefs.notifMinutes),
    if (prefs.notifUnworn) ?_unworn(active, now, prefs.notifMinutes),
  ];
}

Reminder? _laundry(List<Item> active, DateTime now, int minutes) {
  final count = active
      .where((i) => i.inLaundry || i.status == ItemStatus.dirty)
      .length;
  if (count == 0) return null;
  return Reminder(
    kind: ReminderKind.laundry,
    at: nextReminderTime(now, minutes),
    title: '세탁할 옷이 있어요',
    body: '세탁을 기다리는 옷이 $count벌이에요.',
  );
}

Reminder _weekly(
  List<Item> active,
  List<WearEvent> events,
  DateTime now,
  int minutes,
) {
  final at = nextSundayReminder(now, minutes);
  final from = DateTime(at.year, at.month, at.day - 6);
  final to = DateTime(at.year, at.month, at.day + 1);
  final ids = {for (final i in active) i.id};
  final week = events.where(
    (e) =>
        e.kind == EventKind.wear &&
        ids.contains(e.itemId) &&
        !e.occurredAt.isBefore(from) &&
        e.occurredAt.isBefore(to),
  );
  final wears = week.length;
  final worn = {for (final e in week) e.itemId}.length;
  return Reminder(
    kind: ReminderKind.weekly,
    at: at,
    title: '이번 주 옷장 리포트',
    body: wears == 0
        ? '이번 주 착용 기록이 아직 없어요. 오늘 입은 옷부터 남겨 보세요.'
        : '이번 주에 옷 $worn벌을 $wears번 입었어요.',
  );
}

Reminder? _unworn(List<Item> active, DateTime now, int minutes) {
  final at = nextFirstSaturdayReminder(now, minutes);
  final season = Season.ofMonth(at.month);
  final limit = _at(at.year, at.month, at.day - unwornReminderDays, minutes);
  final count = active
      .where(
        (i) =>
            (i.seasons.isEmpty || i.seasons.contains(season)) &&
            !(i.lastWornAt ?? i.createdAt).isAfter(limit),
      )
      .length;
  if (count == 0) return null;
  return Reminder(
    kind: ReminderKind.unworn,
    at: at,
    title: '오래 입지 않은 옷이 있어요',
    body: '$unwornReminderDays일 넘게 입지 않은 옷이 $count벌이에요. 한번 꺼내 보세요.',
  );
}
