// 사진·불투명 배경이 있는 컨트롤의 누름 반응(design.md §8).
//
// 잉크는 가장 가까운 Material 위, 자식 아래에 그려진다. 자식이 불투명하면 반응이
// 가려지므로 [child] 위에 투명한 잉크 층을 덮는다.

import 'package:flutter/material.dart';

class PressOverlay extends StatelessWidget {
  const PressOverlay({
    required this.onTap,
    required this.child,
    this.onLongPress,
    this.borderRadius,
    this.customBorder,
    super.key,
  });

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final BorderRadius? borderRadius;
  final ShapeBorder? customBorder;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              onLongPress: onLongPress,
              borderRadius: borderRadius,
              customBorder: customBorder,
            ),
          ),
        ),
      ],
    );
  }
}
