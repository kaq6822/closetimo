// US1 T035 — 세탁 주기 -/+ 스테퍼. 최소값 1.

import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/widgets/min_touch_target.dart';
import '../../../l10n/l10n.dart';

class WashCycleStepper extends StatelessWidget {
  const WashCycleStepper({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    return Container(
      decoration: BoxDecoration(
        color: surfaces.containerLow,
        borderRadius: BorderRadius.circular(ClosetimoRadius.lg),
      ),
      // #49 — ± 버튼이 48×48 터치 영역을 가지므로 세로 패딩을 줄여 높이를 유지한다.
      padding: const EdgeInsets.symmetric(
        horizontal: ClosetimoSpacing.md,
        vertical: ClosetimoSpacing.space5,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              context.l10n.wearCount,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: ClosetimoColors.ink,
              ),
            ),
          ),
          _RoundButton(
            icon: Icons.remove_rounded,
            semanticLabel: context.l10n.decreaseWearCount,
            background: surfaces.containerLowest,
            foreground: ClosetimoColors.ink,
            onTap: value > 1 ? () => onChanged(value - 1) : null,
          ),
          const SizedBox(width: ClosetimoSpacing.space4),
          SizedBox(
            width: ClosetimoSpacing.space28,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: ClosetimoColors.ink,
              ),
            ),
          ),
          const SizedBox(width: ClosetimoSpacing.space4),
          _RoundButton(
            icon: Icons.add_rounded,
            semanticLabel: context.l10n.increaseWearCount,
            background: ClosetimoColors.primary,
            foreground: ClosetimoColors.onPrimary,
            onTap: () => onChanged(value + 1),
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.semanticLabel,
    required this.background,
    required this.foreground,
    required this.onTap,
  });

  final IconData icon;
  final String semanticLabel;
  final Color background;
  final Color foreground;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final disabled = onTap == null;
    // #17 — 아이콘만 있어 TalkBack이 이름 없이 읽던 ± 버튼에 라벨을 붙인다.
    // #49 — 시각 원(34)은 유지하고 터치 영역만 48×48로 넓힌다.
    return MinTouchTarget(
      onTap: onTap,
      child: Semantics(
        container: true,
        button: true,
        enabled: !disabled,
        label: semanticLabel,
        child: Material(
          color: background.withValues(alpha: disabled ? 0.5 : 1),
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            splashColor: background == ClosetimoColors.primary
                ? ClosetimoColors.pressedOnPrimary
                : null,
            child: SizedBox(
              width: ClosetimoSpacing.space34,
              height: ClosetimoSpacing.space34,
              child: Icon(icon, size: 16, color: foreground),
            ),
          ),
        ),
      ),
    );
  }
}
