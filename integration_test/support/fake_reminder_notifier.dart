// OS 알림 권한 창은 flutter drive로 누를 수 없으므로 항상 허용된 것으로 바꾼다.
// 실제 권한·발송은 실기기에서 따로 확인한다(specs/006-local-reminders).

import 'package:closetimo/core/notifications/reminder_notifier.dart';

class GrantedReminderNotifier implements ReminderNotifier {
  @override
  Future<void> initialize({
    required void Function(ReminderKind) onOpen,
  }) async {}

  @override
  Future<ReminderKind?> launchKind() async => null;

  @override
  Future<bool> hasPermission() async => true;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> openSystemSettings() async {}

  @override
  Future<void> replaceAll(
    List<Reminder> reminders, {
    required DateTime now,
    required ReminderChannel channel,
  }) async {}
}
