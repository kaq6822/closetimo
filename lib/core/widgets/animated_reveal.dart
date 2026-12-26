// 펼침·접힘으로 아래 내용이 한 프레임에 튀지 않게 높이를 이어 준다(design.md §8).

import 'package:flutter/widgets.dart';

import '../../app/theme/tokens.dart';
import '../utils/motion.dart';

class AnimatedReveal extends StatelessWidget {
  const AnimatedReveal({required this.child, super.key});

  /// 보여 줄 내용. null이면 접는다.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final content = child ?? const SizedBox(width: double.infinity);
    if (reduceMotionOf(context)) return content;
    return AnimatedSize(
      duration: ClosetimoMotion.standard,
      curve: ClosetimoMotion.curve,
      alignment: Alignment.topCenter,
      child: content,
    );
  }
}
