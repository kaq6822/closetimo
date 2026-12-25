// 누름 반응(design.md §8). 물결 대신 컨트롤 모양 전체를 옅게 덮는다.
//
// Material 기본 highlight는 짧은 탭에서 나타나기도 전에 사라진다. 이 효과는 끝까지
// 나타난 뒤에 사라지므로 빠르게 눌러도 반응이 보인다.

import 'package:flutter/material.dart';

import 'tokens.dart';

/// [ThemeData.splashFactory]에 넣는 누름 효과.
class PressFillFactory extends InteractiveInkFeatureFactory {
  const PressFillFactory();

  @override
  InteractiveInkFeature create({
    required MaterialInkController controller,
    required RenderBox referenceBox,
    required Offset position,
    required Color color,
    required TextDirection textDirection,
    bool containedInkWell = false,
    RectCallback? rectCallback,
    BorderRadius? borderRadius,
    ShapeBorder? customBorder,
    double? radius,
    VoidCallback? onRemoved,
  }) => PressFill(
    controller: controller,
    referenceBox: referenceBox,
    color: color,
    textDirection: textDirection,
    contained: containedInkWell,
    rectCallback: rectCallback,
    borderRadius: borderRadius,
    customBorder: customBorder,
    radius: radius,
    onRemoved: onRemoved,
  );
}

class PressFill extends InteractiveInkFeature {
  PressFill({
    required super.controller,
    required super.referenceBox,
    required super.color,
    required this.textDirection,
    required this.contained,
    this.rectCallback,
    this.borderRadius,
    super.customBorder,
    this.radius,
    super.onRemoved,
  }) {
    _alpha =
        AnimationController(
            duration: ClosetimoMotion.press,
            reverseDuration: ClosetimoMotion.fast,
            vsync: controller.vsync,
          )
          ..addListener(controller.markNeedsPaint)
          ..addStatusListener(_onStatus)
          ..forward();
    controller.addInkFeature(this);
  }

  final TextDirection textDirection;

  /// false면(InkResponse) 가운데 원으로 그린다.
  final bool contained;
  final RectCallback? rectCallback;
  final BorderRadius? borderRadius;
  final double? radius;

  late final AnimationController _alpha;
  bool _released = false;

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && _released) {
      _alpha.reverse();
    } else if (status == AnimationStatus.dismissed) {
      dispose();
    }
  }

  void _release() {
    if (_released) return;
    _released = true;
    // 나타나는 중이면 끝까지 나타난 뒤 _onStatus가 되돌린다.
    if (_alpha.isCompleted) _alpha.reverse();
  }

  @override
  void confirm() => _release();

  /// 스크롤로 넘어간 누름은 바로 거둔다.
  @override
  void cancel() {
    if (_released) return;
    _released = true;
    _alpha.reverse();
  }

  @override
  void dispose() {
    _alpha.dispose();
    super.dispose();
  }

  @override
  void paintFeature(Canvas canvas, Matrix4 transform) {
    final paint = Paint()
      ..color = color.withValues(alpha: color.a * _alpha.value);
    final rect = rectCallback?.call() ?? Offset.zero & referenceBox.size;
    canvas
      ..save()
      ..transform(transform.storage);
    if (customBorder case final border?) {
      canvas.drawPath(
        border.getOuterPath(rect, textDirection: textDirection),
        paint,
      );
    } else if (!contained) {
      canvas.drawCircle(rect.center, radius ?? rect.shortestSide / 2, paint);
    } else if (borderRadius case final r?) {
      canvas.drawRRect(r.toRRect(rect), paint);
    } else {
      canvas.drawRect(rect, paint);
    }
    canvas.restore();
  }
}
