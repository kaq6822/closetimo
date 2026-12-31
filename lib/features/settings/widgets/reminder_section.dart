// 006 FR-601~604 — 알림 켜고 끄기와 알림 시간.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/notifications/reminder_notifier.dart';
import '../../../core/widgets/action_guard.dart';
import '../../../data/models/user_preferences.dart';
import '../../../data/providers/app_providers.dart';
import '../../../data/reminders/reminder_planner.dart';
import '../../../data/repositories/preferences_repository.dart';
import 'preference_row.dart';
import 'reminder_time_sheet.dart';
import 'settings_section.dart';
import '../../../l10n/l10n.dart';

class ReminderSection extends ConsumerStatefulWidget {
  const ReminderSection({required this.prefs, super.key});

  final UserPreferences prefs;

  @override
  ConsumerState<ReminderSection> createState() => _ReminderSectionState();
}

class _ReminderSectionState extends ConsumerState<ReminderSection>
    with ActionGuardMixin {
  String get _failure => context.l10n.reminderChangeFailed;

  Future<void> _toggle(ReminderKind kind, bool on) async {
    var denied = false;
    await runGuarded(() async {
      final repo = ref.read(preferencesRepositoryProvider);
      if (on) {
        final notifier = ref.read(reminderNotifierProvider);
        if (!await notifier.hasPermission()) {
          if (!await notifier.requestPermission()) {
            denied = true;
            return;
          }
          // 권한이 없는 동안 셋 다 꺼짐으로 보였으므로 저장값도 맞춘다(FR-603).
          for (final other in ReminderKind.values) {
            if (other != kind) await _save(repo, other, false);
          }
        }
      }
      await _save(repo, kind, on);
      ref.invalidate(reminderPermissionProvider);
    }, failureMessage: _failure);
    if (denied && mounted) await _showDenied();
  }

  static Future<void> _save(
    PreferencesRepository repo,
    ReminderKind kind,
    bool on,
  ) => switch (kind) {
    ReminderKind.laundry => repo.setNotifWash(on),
    ReminderKind.weekly => repo.setNotifWeekly(on),
    ReminderKind.unworn => repo.setNotifUnworn(on),
  };

  Future<void> _showDenied() async {
    final open = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.notificationsDeniedTitle),
        content: Text(ctx.l10n.notificationsDeniedBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.close),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l10n.openSettings),
          ),
        ],
      ),
    );
    if (open != true || !mounted) return;
    await runGuarded(
      ref.read(reminderNotifierProvider).openSystemSettings,
      failureMessage: context.l10n.openSettingsFailed,
    );
  }

  TimeOfDay get _time => TimeOfDay(
    hour: widget.prefs.notifMinutes ~/ 60,
    minute: widget.prefs.notifMinutes % 60,
  );

  Future<void> _pickTime() async {
    final minutes = await ReminderTimeSheet.show(
      context,
      initialMinutes: widget.prefs.notifMinutes,
    );
    if (minutes == null || minutes == widget.prefs.notifMinutes || !mounted) {
      return;
    }
    await runGuarded(
      () => ref.read(preferencesRepositoryProvider).setNotifMinutes(minutes),
      failureMessage: _failure,
    );
  }

  @override
  Widget build(BuildContext context) {
    final prefs = widget.prefs;
    final allowed = ref.watch(reminderPermissionProvider).valueOrNull ?? false;
    return SettingsSection(
      title: context.l10n.remindersSection,
      caption: context.l10n.remindersCaption,
      rows: [
        PreferenceRow(
          label: context.l10n.laundryReminder,
          description: context.l10n.laundryReminderDescription,
          toggleValue: allowed && prefs.notifWash,
          onToggle: (v) => _toggle(ReminderKind.laundry, v),
        ),
        PreferenceRow(
          label: context.l10n.weeklyReport,
          description: context.l10n.weeklyReportDescription,
          toggleValue: allowed && prefs.notifWeekly,
          onToggle: (v) => _toggle(ReminderKind.weekly, v),
        ),
        PreferenceRow(
          label: context.l10n.unwornReminder,
          description: context.l10n.unwornReminderDescription(
            unwornReminderDays,
          ),
          toggleValue: allowed && prefs.notifUnworn,
          onToggle: (v) => _toggle(ReminderKind.unworn, v),
        ),
        PreferenceRow(
          label: context.l10n.reminderTime,
          textValue: MaterialLocalizations.of(context).formatTimeOfDay(_time),
          onTap: _pickTime,
        ),
      ],
    );
  }
}
