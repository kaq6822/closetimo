// 006 — 다음 알림 시각과 조건·문구.

import 'package:closetimo/core/notifications/reminder_notifier.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/user_preferences.dart';
import 'package:closetimo/data/models/wear_event.dart';
import 'package:closetimo/data/reminders/reminder_planner.dart';
import 'package:closetimo/l10n/reminder_texts.dart';
import 'package:flutter_test/flutter_test.dart';
import '../support/l10n.dart';

const _eight = 20 * 60;

// 2026-12-26은 토요일이다.
final _now = DateTime(2026, 12, 26, 10);

var _id = 0;

Item _item({
  ItemStatus status = ItemStatus.clean,
  bool inLaundry = false,
  DateTime? lastWornAt,
  DateTime? createdAt,
  DateTime? archivedAt,
  List<Season> seasons = const [],
}) => Item(
  name: '비밀 코트',
  category: Category.outer,
  washCycle: 5,
  createdAt: createdAt ?? DateTime(2026, 12, 20),
  status: status,
  inLaundry: inLaundry,
  lastWornAt: lastWornAt,
  archivedAt: archivedAt,
  seasons: seasons,
)..id = ++_id;

WearEvent _wear(Item item, DateTime at, [EventKind kind = EventKind.wear]) =>
    WearEvent(itemId: item.id, kind: kind, occurredAt: at);

List<Reminder> _plan(
  List<Item> items, {
  bool wash = false,
  bool weekly = false,
  bool unworn = false,
  List<WearEvent> events = const [],
  DateTime? now,
}) => planReminders(
  prefs: UserPreferences(
    notifWash: wash,
    notifWeekly: weekly,
    notifUnworn: unworn,
  ),
  items: items,
  events: events,
  now: now ?? _now,
  texts: LocalizedReminderTexts(koL10n),
);

void main() {
  test('알림 시간 기본값은 오후 8시이고 세 알림은 꺼져 있다', () {
    final prefs = UserPreferences();
    expect(prefs.notifMinutes, UserPreferences.defaultNotifMinutes);
    expect(prefs.notifMinutes, _eight);
    expect(prefs.notifWash || prefs.notifWeekly || prefs.notifUnworn, isFalse);
  });

  group('알림 시각', () {
    test('오늘 시각이 지났거나 정각이면 내일로 넘긴다', () {
      expect(nextReminderTime(_now, _eight), DateTime(2026, 12, 26, 20));
      expect(
        nextReminderTime(DateTime(2026, 12, 26, 20), _eight),
        DateTime(2026, 12, 27, 20),
      );
      expect(
        nextReminderTime(DateTime(2026, 12, 31, 23), 7 * 60 + 5),
        DateTime(2027, 1, 1, 7, 5),
      );
    });

    test('일요일은 당일 알림 시간 전이면 오늘, 지났으면 다음 주다', () {
      expect(nextSundayReminder(_now, _eight), DateTime(2026, 12, 27, 20));
      expect(
        nextSundayReminder(DateTime(2026, 12, 27, 19), _eight),
        DateTime(2026, 12, 27, 20),
      );
      expect(
        nextSundayReminder(DateTime(2026, 12, 27, 21), _eight),
        DateTime(2027, 1, 3, 20),
      );
    });

    test('첫 토요일이 지났으면 다음 달로, 12월은 다음 해로 넘어간다', () {
      expect(nextFirstSaturdayReminder(_now, _eight), DateTime(2027, 1, 2, 20));
      expect(
        nextFirstSaturdayReminder(DateTime(2026, 8, 1, 9), _eight),
        DateTime(2026, 8, 1, 20),
        reason: '1일이 토요일',
      );
      expect(
        nextFirstSaturdayReminder(DateTime(2026, 11, 2), _eight),
        DateTime(2026, 11, 7, 20),
        reason: '1일이 일요일',
      );
    });
  });

  test('모두 꺼져 있거나 활성 옷이 없으면 아무것도 예약하지 않는다', () {
    expect(_plan([_item(inLaundry: true)]), isEmpty);
    expect(_plan([], wash: true, weekly: true, unworn: true), isEmpty);
    expect(
      _plan([_item(archivedAt: _now)], wash: true, weekly: true, unworn: true),
      isEmpty,
    );
  });

  test('세탁 알림은 세탁 필요·바구니 옷을 한 번씩만 세고 없으면 예약하지 않는다', () {
    final r = _plan([
      _item(status: ItemStatus.dirty, inLaundry: true),
      _item(inLaundry: true),
      _item(status: ItemStatus.dirty),
      _item(),
      _item(status: ItemStatus.dirty, archivedAt: _now),
    ], wash: true).single;
    expect(r.kind, ReminderKind.laundry);
    expect(r.at, DateTime(2026, 12, 26, 20));
    expect(r.body, contains('3벌'));
    expect(_plan([_item()], wash: true), isEmpty);
  });

  test('주간 리포트는 월~일 착용만 세고 세탁·지난주·보관 옷은 뺀다', () {
    final a = _item();
    final b = _item();
    final archived = _item(archivedAt: _now);
    final r = _plan(
      [a, b, archived],
      weekly: true,
      events: [
        _wear(a, DateTime(2026, 12, 21)), // 월요일 0시
        _wear(a, DateTime(2026, 12, 24, 9)),
        _wear(b, DateTime(2026, 12, 26, 9)),
        _wear(b, DateTime(2026, 12, 25, 9), EventKind.wash),
        _wear(b, DateTime(2026, 12, 20, 23, 59)), // 지난주 일요일
        _wear(archived, DateTime(2026, 12, 24, 9)),
      ],
    ).single;
    expect(r.at, DateTime(2026, 12, 27, 20));
    expect(r.body, contains('2벌을 3번'));
  });

  test('일요일 알림이 지나면 다음 주 리포트는 새로 센다', () {
    final a = _item();
    final r = _plan(
      [a],
      weekly: true,
      now: DateTime(2026, 12, 27, 21),
      events: [_wear(a, DateTime(2026, 12, 24, 9))],
    ).single;
    expect(r.at, DateTime(2027, 1, 3, 20));
    expect(r.body, contains('기록이 아직 없어요'));
  });

  test('오래 입지 않은 옷은 알림 날 기준 60일이며 등록일을 대신 쓰고 계절을 본다', () {
    // 알림 날은 2027-01-02, 경계는 2026-11-03 20:00.
    final r = _plan([
      _item(lastWornAt: DateTime(2026, 11, 3, 20)),
      _item(lastWornAt: DateTime(2026, 11, 3, 20, 1)),
      _item(createdAt: DateTime(2026, 5, 1)),
      _item(createdAt: DateTime(2026, 5, 1), seasons: const [Season.summer]),
      _item(createdAt: DateTime(2026, 5, 1), seasons: const [Season.winter]),
      _item(createdAt: DateTime(2026, 5, 1), archivedAt: _now),
    ], unworn: true).single;
    expect(r.at, DateTime(2027, 1, 2, 20));
    expect(r.body, contains('3벌'));
    expect(_plan([_item()], unworn: true), isEmpty);
  });

  test('문구에 옷 이름을 넣지 않는다 (FR-609)', () {
    final all = _plan(
      [_item(inLaundry: true, createdAt: DateTime(2026, 5, 1))],
      wash: true,
      weekly: true,
      unworn: true,
    );
    expect(all, hasLength(3));
    for (final r in all) {
      expect('${r.title}${r.body}', isNot(contains('비밀 코트')));
    }
  });
}
