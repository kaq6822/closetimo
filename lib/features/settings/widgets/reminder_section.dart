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
import 'settings_section.dart';

class ReminderSection extends ConsumerStatefulWidget {
  const ReminderSection({required this.prefs, super.key});

  final UserPreferences prefs;

  @override
  ConsumerState<ReminderSection> createState() => _ReminderSectionState();
}

class _ReminderSectionState extends ConsumerState<ReminderSection>
    with ActionGuardMixin {
  static const _failure = '알림 설정을 바꾸지 못했어요. 다시 시도해 주세요.';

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
        title: const Text('알림이 허용되지 않았어요'),
        content: const Text('휴대폰 설정에서 옷장이모 알림을 허용한 뒤 다시 켜 주세요.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('닫기'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('설정 열기'),
          ),
        ],
      ),
    );
    if (open != true || !mounted) return;
    await runGuarded(
      ref.read(reminderNotifierProvider).openSystemSettings,
      failureMessage: '휴대폰 설정을 열지 못했어요.',
    );
  }

  TimeOfDay get _time => TimeOfDay(
    hour: widget.prefs.notifMinutes ~/ 60,
    minute: widget.prefs.notifMinutes % 60,
  );

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
      helpText: '알림 시간',
      cancelText: '취소',
      confirmText: '확인',
    );
    if (picked == null || !mounted) return;
    await runGuarded(
      () => ref
          .read(preferencesRepositoryProvider)
          .setNotifMinutes(picked.hour * 60 + picked.minute),
      failureMessage: _failure,
    );
  }

  @override
  Widget build(BuildContext context) {
    final prefs = widget.prefs;
    final allowed = ref.watch(reminderPermissionProvider).valueOrNull ?? false;
    return SettingsSection(
      title: '알림',
      caption: '이 기기 안에서만 예약하고, 인터넷은 쓰지 않아요.',
      rows: [
        PreferenceRow(
          label: '세탁 알림',
          description: '세탁할 옷이 있으면 알려요',
          toggleValue: allowed && prefs.notifWash,
          onToggle: (v) => _toggle(ReminderKind.laundry, v),
        ),
        PreferenceRow(
          label: '주간 옷장 리포트',
          description: '일요일마다 한 주의 착용 기록을 알려요',
          toggleValue: allowed && prefs.notifWeekly,
          onToggle: (v) => _toggle(ReminderKind.weekly, v),
        ),
        PreferenceRow(
          label: '오래 입지 않은 옷',
          description: '매달 첫 토요일에 $unwornReminderDays일 넘게 안 입은 옷을 알려요',
          toggleValue: allowed && prefs.notifUnworn,
          onToggle: (v) => _toggle(ReminderKind.unworn, v),
        ),
        PreferenceRow(
          label: '알림 시간',
          textValue: MaterialLocalizations.of(context).formatTimeOfDay(_time),
          onTap: _pickTime,
        ),
      ],
    );
  }
}
