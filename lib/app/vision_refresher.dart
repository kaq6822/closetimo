// 005 FR-515 — 앱으로 돌아올 때 기기 내 AI 상태를 다시 확인한다.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/providers/app_providers.dart';

/// 휴대폰 설정에서 Apple Intelligence를 켜거나 끄고 돌아온 경우를 반영한다. 채널 객체가
/// 이전 상태를 기억하므로 함께 새로 만든다. 진행 중인 분석은 이전 객체로 끝까지 간다.
class VisionRefresher extends ConsumerStatefulWidget {
  const VisionRefresher({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<VisionRefresher> createState() => _VisionRefresherState();
}

class _VisionRefresherState extends ConsumerState<VisionRefresher> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => ref
        ..invalidate(nativeVisionProvider)
        ..invalidate(visionCapabilitiesProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
