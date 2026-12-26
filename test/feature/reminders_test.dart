// 006 — 알림 설정 화면(권한·스위치·시간)과 예약 동기화·탭 이동.

import 'dart:async';

import 'package:closetimo/app/reminder_sync.dart';
import 'package:closetimo/app/router.dart';
import 'package:closetimo/app/theme/app_theme.dart';
import 'package:closetimo/core/notifications/reminder_notifier.dart';
import 'package:closetimo/core/utils/clock.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/user_preferences.dart';
import 'package:closetimo/data/models/wear_event.dart';
import 'package:closetimo/data/providers/app_providers.dart';
import 'package:closetimo/data/repositories/wear_history_repository.dart';
import 'package:closetimo/features/settings/settings_screen.dart';
import 'package:closetimo/features/settings/widgets/reminder_time_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../support/attribute_fakes.dart';
import '../support/fake_reminder_notifier.dart';

final _now = DateTime(2026, 12, 26, 10);

const _localizations = [
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

class _FakeHistory implements WearHistoryRepository {
  _FakeHistory(this.events);

  final List<WearEvent> events;

  @override
  Future<List<WearEvent>> eventsSince(DateTime since) async => [
    for (final e in events)
      if (!e.occurredAt.isBefore(since)) e,
  ];
}

Future<void> _pumpSettings(
  WidgetTester tester,
  FakePrefsRepo prefs,
  FakeReminderNotifier notifier, {
  double textScale = 1,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        preferencesRepositoryProvider.overrideWithValue(prefs),
        reminderNotifierProvider.overrideWithValue(notifier),
        clockProvider.overrideWithValue(FixedClock(_now)),
      ],
      child: MaterialApp(
        theme: buildClosetimoTheme(),
        localizationsDelegates: _localizations,
        supportedLocales: const [Locale('ko', 'KR')],
        builder: (ctx, child) => MediaQuery(
          data: MediaQuery.of(
            ctx,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: const Scaffold(body: SettingsScreen()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

bool _isOn(WidgetTester tester, int index) =>
    tester.widget<Switch>(find.byType(Switch).at(index)).value;

Future<void> _tapRow(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

Widget _syncHost({
  required FakeItemRepo items,
  required FakePrefsRepo prefs,
  required FakeReminderNotifier notifier,
  required GoRouter router,
  Clock? clock,
  List<WearEvent> events = const [],
}) => ProviderScope(
  overrides: [
    itemRepositoryProvider.overrideWithValue(items),
    preferencesRepositoryProvider.overrideWithValue(prefs),
    wearHistoryRepositoryProvider.overrideWithValue(_FakeHistory(events)),
    reminderNotifierProvider.overrideWithValue(notifier),
    clockProvider.overrideWithValue(clock ?? FixedClock(_now)),
    goRouterProvider.overrideWithValue(router),
  ],
  child: MaterialApp.router(
    routerConfig: router,
    builder: (_, child) => ReminderSync(child: child!),
  ),
);

GoRouter _router({String initial = '/settings'}) => GoRouter(
  initialLocation: initial,
  routes: [
    for (final path in ['/home', '/wardrobe', '/laundry', '/settings'])
      GoRoute(
        path: path,
        builder: (_, _) => Scaffold(body: Text('PAGE $path')),
      ),
    GoRoute(
      path: '/add-item',
      builder: (_, _) => const Scaffold(body: Text('PAGE add')),
    ),
  ],
);

void main() {
  group('설정', () {
    testWidgets('준비 중 안내가 없고, 권한이 없으면 저장값이 켜짐이어도 꺼짐으로 보인다', (tester) async {
      await _pumpSettings(
        tester,
        FakePrefsRepo(UserPreferences(notifWash: true, notifWeekly: true)),
        FakeReminderNotifier(),
      );
      expect(find.textContaining('준비 중이에요'), findsNothing);
      expect(
        [for (var i = 0; i < 3; i++) _isOn(tester, i)],
        [false, false, false],
      );
      expect(find.text('오후 8:00'), findsOneWidget);
    });

    testWidgets('켤 때 권한을 요청하고, 허용되면 누른 알림만 켜진다', (tester) async {
      final prefs = FakePrefsRepo(UserPreferences(notifWeekly: true));
      final notifier = FakeReminderNotifier();
      await _pumpSettings(tester, prefs, notifier);

      await _tapRow(tester, '세탁 알림');

      expect(notifier.requests, 1);
      expect(prefs.prefs.notifWash, isTrue);
      expect(prefs.prefs.notifWeekly, isFalse, reason: '꺼짐으로 보이던 상태와 맞춘다');
      expect(_isOn(tester, 0), isTrue);
      expect(_isOn(tester, 1), isFalse);

      // 권한이 있으면 다시 묻지 않고 다른 알림을 건드리지 않는다.
      await _tapRow(tester, '오래 입지 않은 옷');
      expect(notifier.requests, 1);
      expect(prefs.prefs.notifWash, isTrue);
      expect(prefs.prefs.notifUnworn, isTrue);

      await _tapRow(tester, '세탁 알림');
      expect(prefs.prefs.notifWash, isFalse);
    });

    testWidgets('거부하면 꺼진 채로 두고 휴대폰 설정을 여는 안내를 보인다', (tester) async {
      final prefs = FakePrefsRepo(UserPreferences());
      final notifier = FakeReminderNotifier(grantOnRequest: false);
      await _pumpSettings(tester, prefs, notifier);

      await _tapRow(tester, '세탁 알림');
      expect(prefs.prefs.notifWash, isFalse);
      expect(find.text('알림이 허용되지 않았어요'), findsOneWidget);

      await tester.tap(find.text('설정 열기'));
      await tester.pumpAndSettle();
      expect(notifier.settingsOpened, 1);
      expect(_isOn(tester, 0), isFalse);
    });

    testWidgets('휠 시트에서 저장을 눌러야 새 시간이 반영된다', (tester) async {
      final prefs = FakePrefsRepo(UserPreferences(notifMinutes: 9 * 60 + 7));
      await _pumpSettings(tester, prefs, FakeReminderNotifier());

      Future<void> openAndPickPm() async {
        await _tapRow(tester, '알림 시간');
        expect(find.byType(ReminderTimeSheet), findsOneWidget);
        await tester.drag(
          find.byType(CupertinoPicker).first,
          const Offset(0, -40),
          warnIfMissed: false,
        );
        await tester.pumpAndSettle();
      }

      await openAndPickPm();
      expect(prefs.prefs.notifMinutes, 9 * 60 + 7, reason: '돌리는 동안은 저장하지 않는다');
      await tester.tap(find.text('취소'));
      await tester.pumpAndSettle();
      expect(prefs.prefs.notifMinutes, 9 * 60 + 7);

      await openAndPickPm();
      await tester.tap(find.text('저장'));
      await tester.pumpAndSettle();
      expect(find.byType(ReminderTimeSheet), findsNothing);
      expect(prefs.prefs.notifMinutes, 21 * 60 + 5, reason: '분은 5분 단위로 맞춘다');
      expect(find.text('오후 9:05'), findsOneWidget);
    });

    testWidgets('휠이 도는 중에 저장을 눌러도 멈춘 시간을 저장한다', (tester) async {
      final prefs = FakePrefsRepo(UserPreferences(notifMinutes: 11 * 60));
      await _pumpSettings(tester, prefs, FakeReminderNotifier());
      await _tapRow(tester, '알림 시간');
      // 오전 11시 → 12시. 오전/오후 휠이 뒤따라 도는 동안 바로 저장한다.
      await tester.drag(
        find.byType(CupertinoPicker).at(1),
        const Offset(0, -40),
        warnIfMissed: false,
      );
      await tester.pump(const Duration(milliseconds: 16));
      await tester.tap(find.text('저장'));
      await tester.pumpAndSettle();
      expect(find.byType(ReminderTimeSheet), findsNothing);
      expect(prefs.prefs.notifMinutes, 12 * 60);
    });

    testWidgets('320dp·글자 2배에서도 휠 시트가 넘치지 않고 저장된다', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final prefs = FakePrefsRepo(UserPreferences(notifMinutes: 61));
      await _pumpSettings(tester, prefs, FakeReminderNotifier(), textScale: 2);
      await _tapRow(tester, '알림 시간');
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text('저장'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('저장'));
      await tester.pumpAndSettle();
      expect(prefs.prefs.notifMinutes, 60);
    });

    testWidgets('320dp·글자 2배에서도 넘치지 않는다', (tester) async {
      tester.view.physicalSize = const Size(320, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await _pumpSettings(
        tester,
        FakePrefsRepo(UserPreferences()),
        FakeReminderNotifier(),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('예약 동기화', () {
    Item basket() =>
        testItem(1, '셔츠', createdAt: DateTime(2026, 12, 1))..inLaundry = true;

    testWidgets('설정이 바뀌면 다시 예약하고, 끄면 모두 취소한다', (tester) async {
      final prefs = FakePrefsRepo(UserPreferences(notifWash: true));
      final notifier = FakeReminderNotifier(permission: true);
      await tester.pumpWidget(
        _syncHost(
          items: FakeItemRepo([basket()]),
          prefs: prefs,
          notifier: notifier,
          router: _router(),
        ),
      );
      await tester.pumpAndSettle();
      expect(notifier.plans.last.single.at, DateTime(2026, 12, 26, 20));

      await prefs.setNotifMinutes(21 * 60);
      await tester.pumpAndSettle();
      expect(notifier.plans.last.single.at, DateTime(2026, 12, 26, 21));

      await prefs.setNotifWash(false);
      await tester.pumpAndSettle();
      expect(notifier.plans.last, isEmpty);
    });

    testWidgets('옷이 바뀌면 다시 예약한다', (tester) async {
      final items = FakeItemRepo([basket()]);
      final notifier = FakeReminderNotifier(permission: true);
      await tester.pumpWidget(
        _syncHost(
          items: items,
          prefs: FakePrefsRepo(UserPreferences(notifWash: true)),
          notifier: notifier,
          router: _router(),
        ),
      );
      await tester.pumpAndSettle();
      expect(notifier.plans.last, hasLength(1));

      items.items.single.inLaundry = false;
      items.notify();
      await tester.pumpAndSettle();
      expect(notifier.plans.last, isEmpty);
    });

    testWidgets('일요일에 예약하는 주간 리포트가 월요일 기록까지 센다', (tester) async {
      final notifier = FakeReminderNotifier(permission: true);
      await tester.pumpWidget(
        _syncHost(
          items: FakeItemRepo([basket()]),
          prefs: FakePrefsRepo(UserPreferences(notifWeekly: true)),
          notifier: notifier,
          router: _router(),
          clock: FixedClock(DateTime(2026, 12, 27, 10)),
          events: [
            for (final day in [20, 21, 27])
              WearEvent(
                itemId: 1,
                kind: EventKind.wear,
                occurredAt: DateTime(2026, 12, day),
              ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(notifier.plans.last.single.body, contains('1벌을 2번'));
    });

    testWidgets('권한이 없으면 비우고, 앱으로 돌아왔을 때 허용돼 있으면 예약한다', (tester) async {
      final notifier = FakeReminderNotifier();
      final clock = FixedClock(_now);
      await tester.pumpWidget(
        _syncHost(
          items: FakeItemRepo([basket()]),
          prefs: FakePrefsRepo(UserPreferences(notifWash: true)),
          notifier: notifier,
          router: _router(),
          clock: clock,
        ),
      );
      await tester.pumpAndSettle();
      expect(notifier.plans.last, isEmpty);

      notifier.permission = true;
      clock.value = DateTime(2026, 12, 28, 9);
      for (final s in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
      await tester.pumpAndSettle();
      expect(notifier.plans.last.single.at, DateTime(2026, 12, 28, 20));
    });

    testWidgets('예약에 실패해도 앱은 그대로 동작한다', (tester) async {
      await tester.pumpWidget(
        _syncHost(
          items: FakeItemRepo([basket()]),
          prefs: FakePrefsRepo(UserPreferences(notifWash: true)),
          notifier: FakeReminderNotifier(permission: true)
            ..scheduleError = StateError('denied'),
          router: _router(),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('PAGE /settings'), findsOneWidget);
    });
  });

  group('알림을 누르면', () {
    Future<FakeReminderNotifier> pump(
      WidgetTester tester,
      GoRouter router, {
      ReminderKind? launched,
    }) async {
      final notifier = FakeReminderNotifier(launched: launched);
      await tester.pumpWidget(
        _syncHost(
          items: FakeItemRepo(),
          prefs: FakePrefsRepo(UserPreferences()),
          notifier: notifier,
          router: router,
        ),
      );
      await tester.pumpAndSettle();
      return notifier;
    }

    testWidgets('종류에 맞는 탭을 연다', (tester) async {
      final notifier = await pump(tester, _router());
      for (final (kind, page) in [
        (ReminderKind.laundry, 'PAGE /laundry'),
        (ReminderKind.weekly, 'PAGE /home'),
        (ReminderKind.unworn, 'PAGE /wardrobe'),
      ]) {
        notifier.onOpen!(kind);
        await tester.pumpAndSettle();
        expect(find.text(page), findsOneWidget);
      }
    });

    testWidgets('종료된 앱이 알림으로 열려도 해당 탭을 연다', (tester) async {
      await pump(tester, _router(), launched: ReminderKind.laundry);
      expect(find.text('PAGE /laundry'), findsOneWidget);
    });

    testWidgets('실제 셸 구조에서도 위에 열린 화면·창이 없을 때만 이동한다', (tester) async {
      phoneViewport(tester);
      final notifier = FakeReminderNotifier();
      late GoRouter router;
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(),
          extra: [
            reminderNotifierProvider.overrideWithValue(notifier),
            wearHistoryRepositoryProvider.overrideWithValue(_FakeHistory([])),
          ],
          appBuilder: (_, child) => ReminderSync(child: child!),
        ),
      );
      await tester.pumpAndSettle();
      router = GoRouter.of(tester.element(find.byType(SafeArea).first));
      String path() => router.state.uri.path;

      unawaited(router.pushNamed(Routes.addItem));
      await tester.pumpAndSettle();
      notifier.onOpen!(ReminderKind.laundry);
      await tester.pumpAndSettle();
      expect(path(), '/add-item');
      router.pop();
      await tester.pumpAndSettle();

      unawaited(
        showDialog<void>(
          context: tester.element(find.byType(SafeArea).first),
          builder: (_) => const AlertDialog(title: Text('진행 중')),
        ),
      );
      await tester.pumpAndSettle();
      notifier.onOpen!(ReminderKind.laundry);
      await tester.pumpAndSettle();
      expect(find.text('진행 중'), findsOneWidget);
      expect(path(), '/home');
      router.pop();
      await tester.pumpAndSettle();

      notifier.onOpen!(ReminderKind.laundry);
      await tester.pumpAndSettle();
      expect(path(), '/laundry');
    });

    testWidgets('작성 중인 화면이 위에 있으면 이동하지 않는다', (tester) async {
      final router = _router();
      final notifier = await pump(tester, router);
      unawaited(router.push('/add-item'));
      await tester.pumpAndSettle();
      notifier.onOpen!(ReminderKind.laundry);
      await tester.pumpAndSettle();
      expect(find.text('PAGE add'), findsOneWidget);
    });
  });
}
