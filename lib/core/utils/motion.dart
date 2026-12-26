// "동작 줄이기" 반영(design.md §8). Android "애니메이션 삭제"는 Flutter가 알아서
// 처리하지만 iOS "동작 줄이기"는 앱이 직접 읽어야 한다.

import 'package:flutter/widgets.dart';

/// 자리 이동 애니메이션을 줄여야 하는가.
bool reduceMotionOf(BuildContext context) =>
    (MediaQuery.maybeDisableAnimationsOf(context) ?? false) ||
    View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion;

/// 동작 줄이기면 0, 아니면 [duration].
Duration motionDuration(BuildContext context, Duration duration) =>
    reduceMotionOf(context) ? Duration.zero : duration;
