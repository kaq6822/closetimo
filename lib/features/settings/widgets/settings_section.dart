// 설정 화면의 제목·안내·행 묶음.

import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({
    required this.title,
    required this.rows,
    this.caption,
    super.key,
  });

  final String title;
  final String? caption;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(
            start: ClosetimoSpacing.space4,
            bottom: ClosetimoSpacing.space12,
          ),
          child: Text(
            title,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: ClosetimoColors.muted,
              letterSpacing: 1,
            ),
          ),
        ),
        if (caption != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: ClosetimoSpacing.space4,
              bottom: ClosetimoSpacing.space12,
            ),
            child: Text(
              caption!,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 12,
                color: ClosetimoColors.muted,
              ),
            ),
          ),
        Container(
          padding: const EdgeInsets.all(ClosetimoSpacing.xs),
          decoration: BoxDecoration(
            color: surfaces.containerLow,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                rows[i],
                if (i < rows.length - 1)
                  const SizedBox(height: ClosetimoSpacing.xs),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
