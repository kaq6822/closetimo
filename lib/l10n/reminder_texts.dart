// 007 — 알림 문구를 앱 언어로 채운다.

import '../core/notifications/reminder_notifier.dart';
import '../data/reminders/reminder_planner.dart';
import '../generated/l10n/app_localizations.dart';

class LocalizedReminderTexts implements ReminderTexts {
  const LocalizedReminderTexts(this._l);

  final AppLocalizations _l;

  @override
  String get laundryTitle => _l.reminderLaundryTitle;
  @override
  String laundryBody(int count) => _l.reminderLaundryBody(count);
  @override
  String get weeklyTitle => _l.reminderWeeklyTitle;
  @override
  String get weeklyEmptyBody => _l.reminderWeeklyEmptyBody;
  @override
  String weeklyBody(int items, int wears) =>
      _l.reminderWeeklyBody(items, wears);
  @override
  String get unwornTitle => _l.reminderUnwornTitle;
  @override
  String unwornBody(int days, int count) => _l.reminderUnwornBody(days, count);
}

ReminderChannel reminderChannelOf(AppLocalizations l) => ReminderChannel(
  name: l.reminderChannelName,
  description: l.reminderChannelDescription,
);
