// FR-023 — 2초 비차단 토스트. Material SnackBar 대신 Overlay 기반으로
// 디자인 패키지의 둥근 알약 + 좌측 체크 스타일을 재현한다.
// 스크린리더가 낭독하도록 live region으로 노출한다(#17).
// #39 — "실행 취소" 같은 액션 버튼을 하나 붙일 수 있다. 액션이 있으면 약 4초간
// 보이고, 버튼 영역만 탭을 받는다.
// 토스트는 한 번에 하나만 둔다. 새 토스트가 이전 것을 대체하고, 탭 화면에서 띄워도
// 루트 Overlay에 올려 위치 기준(화면 바닥)을 통일한다. 새 화면이 열리면 액션 토스트는
// [ActionToastDismisser]가 닫는다.
// #48 — 실패 결과는 [isError]로 오류 아이콘을 써서 성공(체크)과 구분한다(FR-030).

import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../utils/motion.dart';

/// 토스트 노출 위치.
enum ToastPlacement {
  /// 하단 탭 위. 탭 화면과, 토스트 직후 탭 화면으로 복귀하는 흐름의 기본값.
  bottom,

  /// 상단바 바로 아래. 하단 탭이 없고 방금 누른 버튼이 화면 하단에 오기 쉬운
  /// 스크롤 화면(옷 상세)에서 버튼을 가리지 않도록 쓴다(#22).
  top,
}

/// 상단 배치 시 SafeArea 기준 오프셋. 우측 슬롯에 48dp 아이콘 버튼을 둔
/// TopBar 높이(8 + 48 + 8)보다 약간 아래에 둔다.
const double _topOffset = ClosetimoSpacing.huge + ClosetimoSpacing.xl;

/// 하단 배치 시 오프셋. 하단 탭(BottomNav, 약 80dp) 위에 뜨도록 한다.
/// 탭 높이에 맞춘 레이아웃 값이라 간격 토큰 조합으로 쪼개지 않는다.
const double _bottomOffset = 100;

const Duration _plainDuration = Duration(milliseconds: 2000);
const Duration _actionDuration = Duration(milliseconds: 4000);

/// 지금 Overlay에 들어 있는 토스트. 넣을 때 채우고 [_removeToast]로만 비운다.
///
/// `OverlayEntry.mounted`는 첫 빌드 전에는 false이고 제거 뒤에도 다음 빌드까지
/// true라서, 넣고 뺀 상태를 판단하는 데 쓰지 않는다.
OverlayEntry? _current;

/// [_current]에 액션 버튼이 있는지. 있으면 탭을 받으므로 아래 화면을 가린다.
bool _currentHasAction = false;

/// [toast]가 아직 들어 있으면 한 번만 제거한다.
void _removeToast(OverlayEntry? toast) {
  if (toast == null || !identical(_current, toast)) return;
  _current = null;
  _currentHasAction = false;
  toast.remove();
}

/// 액션 토스트를 바로 닫는다. 화면이 바뀔 때 부른다.
///
/// 루트 Overlay의 토스트는 바뀐 화면 위에 남아 그 화면의 버튼을 막는다.
/// 액션이 없는 토스트는 탭을 통과시키므로 그대로 둔다.
void dismissActionToast() {
  if (_currentHasAction) _removeToast(_current);
}

/// 루트 Navigator에 새 화면·시트·메뉴가 열리면 액션 토스트를 닫는다.
/// 하단 탭 전환은 라우트를 쌓지 않으므로 셸이 [dismissActionToast]를 부른다.
class ActionToastDismisser extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      dismissActionToast();

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      dismissActionToast();
}

void showClosetimoToast(
  BuildContext context,
  String message, {
  ToastPlacement placement = ToastPlacement.bottom,
  String? actionLabel,
  VoidCallback? onAction,
  bool isError = false,
}) {
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  showClosetimoToastOn(
    overlay,
    message,
    placement: placement,
    actionLabel: actionLabel,
    onAction: onAction,
    isError: isError,
  );
}

/// 비동기 작업 뒤 호출한 위젯이 사라질 수 있을 때 쓴다. 작업 전에
/// `Overlay.maybeOf(context, rootOverlay: true)`로 [overlay]를 잡아 둔다.
void showClosetimoToastOn(
  OverlayState overlay,
  String message, {
  ToastPlacement placement = ToastPlacement.bottom,
  String? actionLabel,
  VoidCallback? onAction,
  bool isError = false,
}) {
  assert(
    (actionLabel == null) == (onAction == null),
    'actionLabel and onAction must be given together',
  );
  if (!overlay.mounted) return;
  _removeToast(_current);
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (ctx) => _ToastBubble(
      message: message,
      placement: placement,
      isError: isError,
      actionLabel: actionLabel,
      onAction: onAction,
      onDismissed: () => _removeToast(entry),
    ),
  );
  _current = entry;
  _currentHasAction = onAction != null;
  overlay.insert(entry);
}

class _ToastBubble extends StatefulWidget {
  const _ToastBubble({
    required this.message,
    required this.placement,
    required this.onDismissed,
    this.isError = false,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final ToastPlacement placement;
  final VoidCallback onDismissed;
  final bool isError;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  State<_ToastBubble> createState() => _ToastBubbleState();
}

class _ToastBubbleState extends State<_ToastBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctl = AnimationController(
    vsync: this,
    duration: ClosetimoMotion.standard,
  );

  late final CurvedAnimation _curve = CurvedAnimation(
    parent: _ctl,
    curve: ClosetimoMotion.curve,
  );

  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _ctl.forward();
    final duration = widget.onAction == null ? _plainDuration : _actionDuration;
    _timer = Timer(duration, _dismiss);
  }

  Future<void> _dismiss() async {
    _timer.cancel();
    await _ctl.reverse();
    if (!mounted) return;
    widget.onDismissed();
  }

  /// 액션은 한 번만 실행하고 토스트를 닫는다.
  bool _acted = false;

  void _runAction() {
    if (_acted) return;
    _acted = true;
    widget.onAction?.call();
    if (mounted) _dismiss();
  }

  @override
  void dispose() {
    _timer.cancel();
    _curve.dispose();
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    final isTop = widget.placement == ToastPlacement.top;
    final bubble = Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: ClosetimoSpacing.lg,
          vertical: ClosetimoSpacing.space10,
        ),
        decoration: BoxDecoration(
          color: surfaces.containerLowest,
          borderRadius: BorderRadius.circular(ClosetimoRadius.full),
          boxShadow: ClosetimoElevation.ambientShadow,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.isError
                  ? Icons.error_outline_rounded
                  : Icons.check_circle_rounded,
              size: 16,
              color: widget.isError
                  ? ClosetimoColors.error
                  : ClosetimoColors.primary,
            ),
            const SizedBox(width: ClosetimoSpacing.space8),
            Flexible(
              child: Text(
                widget.message,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: ClosetimoColors.ink,
                ),
              ),
            ),
            if (widget.actionLabel != null) ...[
              const SizedBox(width: ClosetimoSpacing.space8),
              TextButton(
                onPressed: _runAction,
                child: Text(widget.actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
    return Positioned(
      top: isTop ? _topOffset : null,
      bottom: isTop ? null : _bottomOffset,
      left: ClosetimoSpacing.xl,
      right: ClosetimoSpacing.xl,
      // 비차단(FR-023) — 토스트가 버튼 위에 겹쳐도 탭은 아래로 통과한다.
      // IgnorePointer는 포인터만 막고 시맨틱(liveRegion)은 유지한다.
      // 액션이 있으면 버튼을 눌러야 하므로 토스트 영역만 탭을 받는다(#39).
      child: IgnorePointer(
        ignoring: widget.onAction == null,
        child: SafeArea(
          top: isTop,
          bottom: !isTop,
          child: Material(
            color: Colors.transparent,
            child: FadeTransition(
              opacity: _curve,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: reduceMotionOf(context)
                      ? Offset.zero
                      : Offset(0, isTop ? -0.4 : 0.4),
                  end: Offset.zero,
                ).animate(_curve),
                child: bubble,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
