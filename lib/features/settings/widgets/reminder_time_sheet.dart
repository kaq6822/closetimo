// 006 FR-604 — 알림 시간을 고르는 하단 휠 시트.

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../l10n/l10n.dart';

/// 분 휠의 간격.
const int reminderMinuteStep = 5;

class ReminderTimeSheet extends StatefulWidget {
  const ReminderTimeSheet({required this.initialMinutes, super.key});

  /// 자정부터의 분.
  final int initialMinutes;

  /// 저장하면 자정부터의 분, 취소하거나 내리면 null을 돌려준다.
  static Future<int?> show(
    BuildContext context, {
    required int initialMinutes,
  }) {
    return showModalBottomSheet<int>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ReminderTimeSheet(initialMinutes: initialMinutes),
    );
  }

  @override
  State<ReminderTimeSheet> createState() => _ReminderTimeSheetState();
}

class _ReminderTimeSheetState extends State<ReminderTimeSheet> {
  // 휠은 간격에 맞는 값만 받는다. 이전 버전에서 1분 단위로 저장한 값은 내려 맞춘다.
  late int _minutes =
      widget.initialMinutes - widget.initialMinutes % reminderMinuteStep;

  /// 아직 움직이는 휠의 수. 오전/오후 휠은 시 휠이 경계를 넘으면 뒤따라 돈다.
  int _scrolling = 0;
  bool _saveRequested = false;

  bool _onScroll(ScrollNotification n) {
    if (n is ScrollStartNotification) _scrolling++;
    if (n is ScrollEndNotification) {
      _scrolling--;
      if (_scrolling == 0 && _saveRequested) _save();
    }
    return true;
  }

  /// 휠이 도는 중에 눌러도 멈춘 뒤의 시간을 저장한다.
  void _save() {
    if (_scrolling > 0) {
      _saveRequested = true;
      return;
    }
    Navigator.of(context).pop(_minutes);
  }

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    return Container(
      decoration: BoxDecoration(
        color: surfaces.containerLowest,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(ClosetimoRadius.xl),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        ClosetimoSpacing.lg,
        ClosetimoSpacing.md,
        ClosetimoSpacing.lg,
        ClosetimoSpacing.lg,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: surfaces.containerHigh,
                    borderRadius: BorderRadius.circular(
                      ClosetimoRadius.hairline,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: ClosetimoSpacing.space18),
              Text(
                context.l10n.reminderTime,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: ClosetimoColors.ink,
                ),
              ),
              const SizedBox(height: ClosetimoSpacing.xs),
              Text(
                context.l10n.reminderTimeHint,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 13,
                  color: ClosetimoColors.muted,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: ClosetimoSpacing.md),
              SizedBox(
                height: ClosetimoSize.timeWheelHeight,
                // 휠은 줄 높이가 고정이라 글자가 잘리지 않는 배율까지만 키운다.
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.3,
                  child: CupertinoTheme(
                    data: const CupertinoThemeData(
                      brightness: Brightness.light,
                      primaryColor: ClosetimoColors.primary,
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 21,
                          color: ClosetimoColors.ink,
                        ),
                      ),
                    ),
                    child: NotificationListener<ScrollNotification>(
                      onNotification: _onScroll,
                      child: CupertinoDatePicker(
                        mode: CupertinoDatePickerMode.time,
                        minuteInterval: reminderMinuteStep,
                        // 날짜는 쓰지 않는다. 서머타임 영향이 없는 임의의 날이다.
                        initialDateTime: DateTime(
                          2026,
                          1,
                          1,
                          _minutes ~/ 60,
                          _minutes % 60,
                        ),
                        onDateTimeChanged: (t) =>
                            _minutes = t.hour * 60 + t.minute,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: ClosetimoSpacing.md),
              Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(context.l10n.cancel),
                  ),
                  const Spacer(),
                  PrimaryButton(
                    label: context.l10n.save,
                    leading: const Icon(Icons.check_rounded),
                    onPressed: _save,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
