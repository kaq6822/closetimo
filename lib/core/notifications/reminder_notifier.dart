// 006 — 기기 안에서만 예약하는 알림(서버 푸시 없음). 플러그인 의존을 이 파일에 가둔다.

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

/// 알림 종류. 순서가 알림 id이므로 값은 끝에만 추가한다.
enum ReminderKind { laundry, weekly, unworn }

/// 예약할 알림 1건. [at]은 현지 시각이다.
@immutable
class Reminder {
  const Reminder({
    required this.kind,
    required this.at,
    required this.title,
    required this.body,
  });

  final ReminderKind kind;
  final DateTime at;
  final String title;
  final String body;

  @override
  bool operator ==(Object other) =>
      other is Reminder &&
      other.kind == kind &&
      other.at == at &&
      other.title == title &&
      other.body == body;

  @override
  int get hashCode => Object.hash(kind, at, title, body);

  @override
  String toString() => 'Reminder(${kind.name}, $at, $body)';
}

/// Android 알림 채널의 이름·설명. 휴대폰 설정 화면에 앱 언어로 보인다(007).
@immutable
class ReminderChannel {
  const ReminderChannel({required this.name, required this.description});

  final String name;
  final String description;

  @override
  bool operator ==(Object other) =>
      other is ReminderChannel &&
      other.name == name &&
      other.description == description;

  @override
  int get hashCode => Object.hash(name, description);
}

abstract interface class ReminderNotifier {
  /// 알림을 누르면 [onOpen]을 부른다. 권한은 요청하지 않는다.
  Future<void> initialize({required void Function(ReminderKind) onOpen});

  /// 종료된 앱이 알림을 눌러 열렸으면 그 종류.
  Future<ReminderKind?> launchKind();

  Future<bool> hasPermission();

  /// OS 권한을 요청하고 결과를 돌려준다. 이미 거부했으면 창 없이 false다.
  Future<bool> requestPermission();

  /// 휴대폰 설정의 앱 알림 화면을 연다.
  Future<void> openSystemSettings();

  /// 예약 전체를 [reminders]로 바꾼다. 목록에 없는 종류는 취소한다.
  ///
  /// [now] 직전에 울렸어야 하지만 OS가 늦추고 있는 알림은 그대로 둔다. 한 종류의 실패는
  /// 로그만 남기고 나머지를 계속한다.
  Future<void> replaceAll(
    List<Reminder> reminders, {
    required DateTime now,
    required ReminderChannel channel,
  });
}

class LocalReminderNotifier implements ReminderNotifier {
  LocalReminderNotifier([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  /// 채널 id. 사용자의 OS 알림 설정이 여기에 묶이므로 바꾸지 않는다.
  static const _channelId = 'reminders';

  /// 마지막으로 OS에 반영한 채널 이름·설명.
  ReminderChannel? _syncedChannel;

  /// 이미 만든 채널의 이름·설명을 앱 언어로 맞춘다(FR-705). 플러그인은 알림을 띄울 때 없는
  /// 채널만 만들고 있는 채널은 고치지 않는다. 알림을 쓴 적이 없으면 채널을 만들지 않는다.
  Future<void> _syncChannel(
    ReminderChannel channel, {
    required bool use,
  }) async {
    final android = _android;
    if (android == null || channel == _syncedChannel) return;
    try {
      if (!use) {
        final existing = await android.getNotificationChannels();
        if (existing == null || !existing.any((c) => c.id == _channelId)) {
          return;
        }
      }
      await android.createNotificationChannel(
        AndroidNotificationChannel(
          _channelId,
          channel.name,
          description: channel.description,
        ),
      );
      _syncedChannel = channel;
    } catch (error) {
      debugPrint('Failed to update the reminder channel: $error');
    }
  }

  static NotificationDetails _details(ReminderChannel channel) =>
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          channel.name,
          channelDescription: channel.description,
        ),
        iOS: const DarwinNotificationDetails(),
      );

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  IOSFlutterLocalNotificationsPlugin? get _ios => _plugin
      .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin
      >();

  /// Android가 배터리를 아끼려 알림을 늦출 수 있는 시간. 이보다 오래된 예약은 버린다.
  static const _lateWindow = Duration(hours: 1);

  // payload는 `종류@예약 시각(epoch ms)`이다.
  static String _payload(Reminder r) =>
      '${r.kind.name}@${r.at.millisecondsSinceEpoch}';

  static ReminderKind? _kindOf(NotificationResponse? response) =>
      ReminderKind.values.asNameMap()[response?.payload?.split('@').first];

  /// 시각이 막 지났는데 아직 울리지 않은 알림의 id.
  Future<Set<int>> _lateIds(DateTime now) async {
    final late = <int>{};
    final List<PendingNotificationRequest> pending;
    try {
      pending = await _plugin.pendingNotificationRequests();
    } catch (error) {
      debugPrint('Failed to read pending reminders: $error');
      return late;
    }
    for (final p in pending) {
      final ms = int.tryParse(p.payload?.split('@').last ?? '');
      if (ms == null) continue;
      final delay = now.difference(DateTime.fromMillisecondsSinceEpoch(ms));
      if (!delay.isNegative && delay < _lateWindow) late.add(p.id);
    }
    return late;
  }

  @override
  Future<void> initialize({required void Function(ReminderKind) onOpen}) async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_reminder'),
        // 권한은 사용자가 알림을 켤 때만 요청한다(FR-602).
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) {
        final kind = _kindOf(response);
        if (kind != null) onOpen(kind);
      },
    );
  }

  @override
  Future<ReminderKind?> launchKind() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details == null || !details.didNotificationLaunchApp) return null;
    return _kindOf(details.notificationResponse);
  }

  @override
  Future<bool> hasPermission() async =>
      await _android?.areNotificationsEnabled() ??
      (await _ios?.checkPermissions())?.isEnabled ??
      false;

  @override
  Future<bool> requestPermission() async =>
      await _android?.requestNotificationsPermission() ??
      await _ios?.requestPermissions(alert: true, sound: true) ??
      false;

  @override
  Future<void> openSystemSettings() async {
    await _plugin.openAppNotificationSettings();
  }

  @override
  Future<void> replaceAll(
    List<Reminder> reminders, {
    required DateTime now,
    required ReminderChannel channel,
  }) async {
    await _syncChannel(channel, use: reminders.isNotEmpty);
    final byKind = {for (final r in reminders) r.kind: r};
    final late = byKind.isEmpty ? const <int>{} : await _lateIds(now);
    for (final kind in ReminderKind.values) {
      final r = byKind[kind];
      if (r != null && late.contains(kind.index)) continue;
      try {
        await (r == null
            ? _plugin.cancel(id: kind.index)
            : _schedule(r, channel));
      } catch (error) {
        debugPrint('Failed to update ${kind.name} reminder: $error');
      }
    }
  }

  // 단발 예약이므로 절대 시각(UTC)이면 충분하다. 같은 id는 덮어쓴다.
  Future<void> _schedule(Reminder r, ReminderChannel channel) =>
      _plugin.zonedSchedule(
        id: r.kind.index,
        title: r.title,
        body: r.body,
        payload: _payload(r),
        scheduledDate: tz.TZDateTime.from(r.at, tz.UTC),
        notificationDetails: _details(channel),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
}

final reminderNotifierProvider = Provider<ReminderNotifier>(
  (ref) => LocalReminderNotifier(),
);

/// 지금 알림을 보낼 수 있는지. OS 설정에서 바뀔 수 있어 앱을 다시 열 때 무효화한다.
final reminderPermissionProvider = FutureProvider<bool>((ref) async {
  try {
    return await ref.watch(reminderNotifierProvider).hasPermission();
  } catch (error) {
    debugPrint('Failed to check notification permission: $error');
    return false;
  }
});
