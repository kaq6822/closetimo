// US5 T073 — 설정 항목 행 (토글 또는 텍스트 값).
// 텍스트 값 행은 탭 동작이 없으므로 chevron을 그리지 않는다(#16).
// 이동 행([onTap])만 chevron을 그린다(#44 보관함).

import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';

class PreferenceRow extends StatelessWidget {
  const PreferenceRow({
    required this.label,
    this.description,
    this.toggleValue,
    this.onToggle,
    this.textValue,
    this.onTap,
    super.key,
  });

  final String label;

  /// 라벨 아래에 붙는 짧은 설명(006 알림 조건).
  final String? description;
  final bool? toggleValue;
  final ValueChanged<bool>? onToggle;
  final String? textValue;

  /// 다른 화면으로 이동하는 행의 탭 동작. 지정하면 우측에 chevron을 그린다.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    // #17 — 스위치 행은 라벨과 스위치를 한 노드로 합쳐 TalkBack이
    // "세탁 알림, 스위치, 켜짐"처럼 함께 읽게 하고, 스위치뿐 아니라 행 전체
    // 탭으로도 토글한다(표준 설정 UX).
    final toggleable = toggleValue != null && onToggle != null;
    return MergeSemantics(
      child: Material(
        color: surfaces.containerLowest,
        borderRadius: BorderRadius.circular(ClosetimoRadius.md),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: toggleable ? () => onToggle!(!toggleValue!) : onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: ClosetimoSpacing.space18,
              vertical: ClosetimoSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 14,
                          color: ClosetimoColors.ink,
                        ),
                      ),
                      if (description != null) ...[
                        const SizedBox(height: ClosetimoSpacing.space4),
                        Text(
                          description!,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 12,
                            color: ClosetimoColors.muted,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (toggleable)
                  Switch.adaptive(
                    value: toggleValue!,
                    onChanged: onToggle,
                    activeThumbColor: ClosetimoColors.onPrimary,
                    activeTrackColor: ClosetimoColors.primary,
                  )
                else if (textValue != null || onTap != null)
                  // 005 — 긴 안내 값(예: Apple Intelligence 안내)은 넘치지 않고 줄바꿈한다.
                  Flexible(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (textValue != null)
                            Flexible(
                              child: Text(
                                textValue!,
                                textAlign: TextAlign.end,
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13,
                                  color: ClosetimoColors.muted,
                                ),
                              ),
                            ),
                          if (onTap != null)
                            const Icon(
                              Icons.chevron_right_rounded,
                              size: 20,
                              color: ClosetimoColors.muted,
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
