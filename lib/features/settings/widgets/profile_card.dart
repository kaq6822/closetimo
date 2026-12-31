// US5 T072 — 설정 프로필 카드.

import 'package:flutter/material.dart';

import '../../../app/theme/tokens.dart';
import '../../../l10n/l10n.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({required this.monthsTogether, super.key});

  final int monthsTogether;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ClosetimoSpacing.space20),
      decoration: BoxDecoration(
        color: ClosetimoColors.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ClosetimoColors.bgMint,
            ),
            alignment: Alignment.center,
            child: Text(
              context.l10n.curatorInitial,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: ClosetimoColors.primary,
              ),
            ),
          ),
          const SizedBox(width: ClosetimoSpacing.space14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.curatorName,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: ClosetimoColors.onPrimary,
                  ),
                ),
                const SizedBox(height: ClosetimoSpacing.space2),
                Text(
                  monthsTogether <= 0
                      ? context.l10n.curatorSinceToday
                      : context.l10n.curatorMonths(monthsTogether),
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 12,
                    color: ClosetimoColors.onPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
