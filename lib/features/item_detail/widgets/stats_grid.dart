// US3 T051 — 옷 상세 2x2 통계 카드.

import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/item.dart';
import '../../../l10n/l10n.dart';

class StatsGrid extends StatelessWidget {
  const StatsGrid({required this.item, super.key});

  final Item item;

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    return Container(
      decoration: BoxDecoration(
        color: surfaces.containerLow,
        borderRadius: BorderRadius.circular(ClosetimoRadius.xl),
      ),
      padding: const EdgeInsets.all(ClosetimoSpacing.space10),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: context.l10n.wearsSinceWash,
                  value: '${item.wearSinceWash}',
                  trailing: context.l10n.wearsOfCycle(item.washCycle),
                  hint: context.l10n.washGoal(item.washCycle),
                  bg: surfaces.containerLowest,
                ),
              ),
              const SizedBox(width: ClosetimoSpacing.space10),
              Expanded(
                child: _StatCard(
                  label: context.l10n.totalWears,
                  value: '${item.totalWears}',
                  trailing: context.l10n.timesSuffix,
                  bg: surfaces.containerLowest,
                ),
              ),
            ],
          ),
          const SizedBox(height: ClosetimoSpacing.space10),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: context.l10n.lastWashed,
                  value: item.lastWashedAt == null
                      ? '—'
                      : formatMonthDayOrDash(item.lastWashedAt, context.l10n),
                  smallValue: true,
                  bg: surfaces.containerLowest,
                ),
              ),
              const SizedBox(width: ClosetimoSpacing.space10),
              Expanded(
                child: _StatCard(
                  label: context.l10n.purchaseDate,
                  value: item.purchasedAt == null
                      ? '—'
                      : formatFullDate(item.purchasedAt!, context.l10n),
                  smallValue: true,
                  bg: surfaces.containerLowest,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.bg,
    this.trailing,
    this.hint,
    this.smallValue = false,
  });

  final String label;
  final String value;
  final String? trailing;
  final String? hint;
  final Color bg;
  final bool smallValue;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(ClosetimoRadius.lg + 2),
      ),
      padding: const EdgeInsets.all(ClosetimoSpacing.space18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 10,
              letterSpacing: 1,
              color: ClosetimoColors.muted,
            ),
          ),
          const SizedBox(height: ClosetimoSpacing.sm),
          RichText(
            // "0 /5"·"12×"는 아랍어·히브리어에서도 숫자 순서를 유지한다.
            textDirection: TextDirection.ltr,
            text: TextSpan(
              text: value,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: smallValue ? 17 : 28,
                fontWeight: FontWeight.w700,
                color: ClosetimoColors.ink,
              ),
              children: trailing != null
                  ? [
                      TextSpan(
                        text: trailing,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: ClosetimoColors.muted,
                        ),
                      ),
                    ]
                  : null,
            ),
          ),
          if (hint != null) ...[
            const SizedBox(height: ClosetimoSpacing.sm),
            Text(
              hint!,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 10,
                color: ClosetimoColors.muted,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
