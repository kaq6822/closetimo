// 006 — 플러그인 호출: 예약 id·UTC 시각, 늦은 알림 보존, 실패 격리.

import 'package:closetimo/core/notifications/reminder_notifier.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';

const _channel = MethodChannel('dexterous.com/flutter/local_notifications');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final calls = <MethodCall>[];
  var pending = <Map<String, Object?>>[];
  int? failingId;
  var pendingFails = false;
  var channelExists = false;

  setUp(() {
    calls.clear();
    pending = [];
    failingId = null;
    pendingFails = false;
    channelExists = false;
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    messenger.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call);
      if (call.method == 'pendingNotificationRequests') {
        if (pendingFails) throw PlatformException(code: 'fail');
        return pending;
      }
      if (call.method == 'getNotificationChannels') {
        return [
          if (channelExists)
            {
              'id': 'reminders',
              'name': '옷장 알림',
              'description': '',
              'groupId': null,
              'showBadge': true,
              'importance': 3,
              'bypassDnd': false,
              'playSound': true,
              'soundSource': 0,
              'sound': null,
              'enableLights': false,
              'enableVibration': true,
              'vibrationPattern': null,
              'ledColor': 0,
              'audioAttributesUsage': 5,
            },
        ];
      }
      if (call.method == 'zonedSchedule' &&
          (call.arguments as Map)['id'] == failingId) {
        throw PlatformException(code: 'fail');
      }
      return null;
    });
  });
  tearDown(() {
    messenger.setMockMethodCallHandler(_channel, null);
    debugDefaultTargetPlatformOverride = null;
  });

  // 플러그인이 현재 시각보다 뒤인지 확인하므로 실제 시각을 기준으로 한다.
  final now = DateTime.now();
  Reminder reminder(ReminderKind kind) => Reminder(
    kind: kind,
    at: now.add(const Duration(days: 1)),
    title: 't',
    body: 'b',
  );
  Map<String, Object?> waiting(ReminderKind kind, Duration ago) => {
    'id': kind.index,
    'title': 't',
    'body': 'b',
    'payload': '${kind.name}@${now.subtract(ago).millisecondsSinceEpoch}',
  };
  const channel = ReminderChannel(name: 'n', description: 'd');
  List<int> ids(String method) => [
    for (final c in calls)
      if (c.method == method) (c.arguments as Map)['id'] as int,
  ];

  test('목록에 있는 종류는 예약하고 없는 종류는 취소한다', () async {
    await LocalReminderNotifier().replaceAll(
      [reminder(ReminderKind.weekly)],
      now: now,
      channel: channel,
    );
    expect(ids('zonedSchedule'), [ReminderKind.weekly.index]);
    expect(ids('cancel'), [
      ReminderKind.laundry.index,
      ReminderKind.unworn.index,
    ]);
    final args =
        calls.firstWhere((c) => c.method == 'zonedSchedule').arguments as Map;
    expect(args['timeZoneName'], 'Etc/UTC');
    expect(args['payload'], startsWith('weekly@'));
    // 007 — 채널 이름은 앱 언어로 넘긴다. id는 언어와 무관하게 고정이다.
    final android = args['platformSpecifics'] as Map;
    expect(android['channelId'], 'reminders');
    expect(android['channelName'], 'n');
  });

  group('알림 채널 이름(007 FR-705)', () {
    List<Object?> channelNames() => [
      for (final c in calls)
        if (c.method == 'createNotificationChannel')
          (c.arguments as Map)['name'],
    ];
    const other = ReminderChannel(name: 'n2', description: 'd2');

    test('언어가 바뀔 때만 채널을 다시 만들어 이름을 고친다', () async {
      final notifier = LocalReminderNotifier();
      final weekly = [reminder(ReminderKind.weekly)];
      await notifier.replaceAll(weekly, now: now, channel: channel);
      await notifier.replaceAll(weekly, now: now, channel: channel);
      expect(channelNames(), ['n']);
      await notifier.replaceAll(weekly, now: now, channel: other);
      expect(channelNames(), ['n', 'n2']);
    });

    test('예약이 없어도 이미 있는 채널은 고치고, 없으면 만들지 않는다', () async {
      final notifier = LocalReminderNotifier();
      await notifier.replaceAll(const [], now: now, channel: channel);
      expect(channelNames(), isEmpty);
      channelExists = true;
      await notifier.replaceAll(const [], now: now, channel: channel);
      expect(channelNames(), ['n']);
    });
  });

  test('막 지났지만 아직 울리지 않은 알림은 다음 예약으로 덮어쓰지 않는다', () async {
    pending = [
      waiting(ReminderKind.laundry, const Duration(minutes: 5)),
      waiting(ReminderKind.weekly, const Duration(hours: 2)),
      waiting(ReminderKind.unworn, const Duration(hours: -3)),
    ];
    await LocalReminderNotifier().replaceAll(
      [for (final k in ReminderKind.values) reminder(k)],
      now: now,
      channel: channel,
    );
    expect(ids('zonedSchedule'), [
      ReminderKind.weekly.index,
      ReminderKind.unworn.index,
    ]);
  });

  test('늦은 알림이라도 조건이 사라지면 취소한다', () async {
    pending = [waiting(ReminderKind.laundry, const Duration(minutes: 5))];
    await LocalReminderNotifier().replaceAll(
      [reminder(ReminderKind.weekly)],
      now: now,
      channel: channel,
    );
    expect(ids('cancel'), contains(ReminderKind.laundry.index));
  });

  test('대기 목록을 읽지 못해도 예약과 취소를 계속한다', () async {
    pendingFails = true;
    await LocalReminderNotifier().replaceAll(
      [reminder(ReminderKind.weekly)],
      now: now,
      channel: channel,
    );
    expect(ids('zonedSchedule'), [ReminderKind.weekly.index]);
    expect(ids('cancel'), hasLength(2));
  });

  test('한 종류의 예약이 실패해도 나머지를 계속한다', () async {
    failingId = ReminderKind.laundry.index;
    await LocalReminderNotifier().replaceAll(
      [reminder(ReminderKind.laundry), reminder(ReminderKind.weekly)],
      now: now,
      channel: channel,
    );
    expect(ids('zonedSchedule'), contains(ReminderKind.weekly.index));
    expect(ids('cancel'), [ReminderKind.unworn.index]);
  });
}
