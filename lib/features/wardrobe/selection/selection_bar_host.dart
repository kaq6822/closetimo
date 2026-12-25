// 선택 바를 아래에서 올리고 내린다. 한 프레임에 나타나면 목록이 튀고 방금 고른
// 타일이 화면 밖으로 밀린다.

import 'package:flutter/widgets.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/utils/motion.dart';

class SelectionBarHost extends StatefulWidget {
  const SelectionBarHost({
    required this.bar,
    required this.onEntering,
    super.key,
  });

  /// 선택 모드의 바. null이면 내린다.
  final Widget? bar;

  /// 바가 올라오는 동안 프레임마다 부른다.
  final VoidCallback onEntering;

  @override
  State<SelectionBarHost> createState() => _SelectionBarHostState();
}

class _SelectionBarHostState extends State<SelectionBarHost>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctl;
  late final CurvedAnimation _curve;

  /// 내려가는 동안에도 그릴 마지막 바.
  Widget? _shown;

  @override
  void initState() {
    super.initState();
    _shown = widget.bar;
    _ctl = AnimationController(vsync: this, value: _shown == null ? 0 : 1)
      ..addListener(_onTick);
    _curve = CurvedAnimation(parent: _ctl, curve: ClosetimoMotion.curve);
  }

  void _onTick() {
    if (widget.bar != null) widget.onEntering();
  }

  @override
  void didUpdateWidget(SelectionBarHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    final wasShown = oldWidget.bar != null;
    final shows = widget.bar != null;
    if (shows) _shown = widget.bar;
    if (wasShown == shows) return;
    _ctl.duration = motionDuration(context, ClosetimoMotion.standard);
    if (shows) {
      _ctl.forward();
    } else {
      _ctl.reverse().whenComplete(() {
        if (mounted && widget.bar == null) setState(() => _shown = null);
      });
    }
  }

  @override
  void dispose() {
    _curve.dispose();
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_shown == null) return const SizedBox.shrink();
    return IgnorePointer(
      ignoring: widget.bar == null,
      child: SizeTransition(
        sizeFactor: _curve,
        alignment: Alignment.topCenter,
        child: _shown,
      ),
    );
  }
}
