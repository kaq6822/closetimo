import 'package:closetimo/core/notifications/reminder_notifier.dart';

/// 권한 상태와 예약 결과를 기록하는 [ReminderNotifier] fake.
class FakeReminderNotifier implements ReminderNotifier {
  FakeReminderNotifier({
    this.permission = false,
    this.grantOnRequest = true,
    this.launched,
  });

  bool permission;
  bool grantOnRequest;
  ReminderKind? launched;
  Object? scheduleError;

  int requests = 0;
  int settingsOpened = 0;
  final plans = <List<Reminder>>[];
  void Function(ReminderKind)? onOpen;

  @override
  Future<void> initialize({
    required void Function(ReminderKind) onOpen,
  }) async => this.onOpen = onOpen;

  @override
  Future<ReminderKind?> launchKind() async => launched;

  @override
  Future<bool> hasPermission() async => permission;

  @override
  Future<bool> requestPermission() async {
    requests++;
    return permission = grantOnRequest;
  }

  @override
  Future<void> openSystemSettings() async => settingsOpened++;

  @override
  Future<void> replaceAll(
    List<Reminder> reminders, {
    required DateTime now,
    required ReminderChannel channel,
  }) async {
    if (scheduleError case final e?) throw e;
    plans.add(reminders);
  }
}
