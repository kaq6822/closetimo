// FR-008 — 옷 타일 좌상단 "깨끗함" / "세탁 필요" 라벨.

import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../l10n/l10n.dart';

enum StatusLabelVariant { clean, dirty }

class StatusLabel extends StatelessWidget {
  const StatusLabel({required this.variant, super.key});

  final StatusLabelVariant variant;

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    final isClean = variant == StatusLabelVariant.clean;
    // 사진 위에서도 읽히도록 반투명 토큰을 흰 표면에 섞어 불투명하게 쓴다.
    final bg = isClean
        ? Color.alphaBlend(surfaces.tertiarySoft, surfaces.containerLowest)
        : surfaces.containerHighest;
    final fg = isClean ? ClosetimoColors.tertiary : ClosetimoColors.inkSoft;
    final icon = isClean ? Icons.check_rounded : Icons.opacity_rounded;
    final text = isClean
        ? context.l10n.statusClean
        : context.l10n.statusNeedsWash;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ClosetimoSpacing.space10,
        vertical: ClosetimoSpacing.space5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(ClosetimoRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: fg),
          const SizedBox(width: ClosetimoSpacing.xs),
          // #19 — 큰 글꼴에서 "세탁 필/요"처럼 끊기지 않게 한 줄로 둔다.
          Text(
            text,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
