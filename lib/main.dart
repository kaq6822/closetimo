// 옷장이모(Closetimo) entry point — Phase 2 T029 본격 부트스트랩.
// 단일 MaterialApp.router로 평탄화하고, Isar 초기화 게이팅은 router의
// builder 내부에서 처리한다(중첩 MaterialApp 금지).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app_locale.dart';
import 'app/reminder_sync.dart';
import 'app/router.dart';
import 'app/theme/app_theme.dart';
import 'app/theme/tokens.dart';
import 'app/vision_refresher.dart';
import 'core/utils/date_formatter.dart';
import 'data/providers/app_providers.dart';
import 'data/providers/isar_provider.dart';
import 'l10n/l10n.dart';

Future<void> main() => runClosetimo();

/// [overrides]는 E2E에서 OS 권한 창처럼 자동화할 수 없는 의존을 바꿀 때만 쓴다.
Future<void> runClosetimo({List<Override> overrides = const []}) async {
  WidgetsFlutterBinding.ensureInitialized();
  useLatinDateDigits();
  // 휴대폰 폼팩터 한정 제품이므로 세로로 고정한다(#20).
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
  ]);
  runApp(ProviderScope(overrides: overrides, child: const ClosetimoApp()));
}

class ClosetimoApp extends ConsumerWidget {
  const ClosetimoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Isar 초기화 + prefs 첫 emit이 모두 완료된 후에만 router를 빌드한다.
    // FR-022(lastTab 복원)는 goRouterProvider 생성 시점에 prefs.value를
    // 동기적으로 읽어야 하므로 본 게이팅이 필요하다.
    final isar = ref.watch(isarProvider);
    return isar.when(
      loading: () => const _BootApp(home: _SplashScreen()),
      error: (e, _) => _BootApp(home: _ErrorScreen(error: e)),
      data: (_) {
        final prefs = ref.watch(preferencesStreamProvider);
        return prefs.when(
          loading: () => const _BootApp(home: _SplashScreen()),
          error: (e, _) => _BootApp(home: _ErrorScreen(error: e)),
          data: (_) => _RouterApp(),
        );
      },
    );
  }
}

/// 저장소가 준비되기 전 화면(로딩·초기화 실패)을 감싸는 앱.
class _BootApp extends StatelessWidget {
  const _BootApp({required this.home});

  final Widget home;

  @override
  Widget build(BuildContext context) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    localeListResolutionCallback: resolveAppLocale,
    home: home,
  );
}

class _RouterApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appName,
      debugShowCheckedModeBanner: false,
      theme: buildClosetimoTheme(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: resolveAppLocale,
      routerConfig: router,
      builder: (_, child) =>
          VisionRefresher(child: ReminderSync(child: child!)),
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator.adaptive()),
    );
  }
}

class _ErrorScreen extends StatelessWidget {
  const _ErrorScreen({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(ClosetimoSpacing.xl),
        child: Center(
          child: Text(
            context.l10n.initFailed('$error'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ),
    );
  }
}
