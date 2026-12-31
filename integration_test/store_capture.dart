// 스토어 스크린샷·앱 미리보기 원본 촬영(회귀 테스트가 아니므로 _test를 붙이지 않는다).
// 실행과 합성은 tool/store/README.md를 따른다. 앱 데이터가 비어 있어야 한다.
//
//   STORE_GARMENTS  배경 제거 PNG 폴더(시뮬레이터는 Mac 경로를 그대로 읽는다)
//   STORE_MODE      shots | video

import 'package:closetimo/core/notifications/reminder_notifier.dart';
import 'package:closetimo/core/utils/clock.dart';
import 'package:closetimo/core/widgets/top_bar.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/providers/isar_provider.dart';
import 'package:closetimo/features/wardrobe/widgets/garment_tile.dart';
import 'package:closetimo/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/e2e_helpers.dart';
import 'support/fake_reminder_notifier.dart';
import 'support/store_seed.dart';

const _garments = String.fromEnvironment('STORE_GARMENTS');
const _mode = String.fromEnvironment('STORE_MODE', defaultValue: 'shots');

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> open(WidgetTester tester) async {
    useKoreanApp(tester);
    await app.runClosetimo(
      overrides: [
        clockProvider.overrideWithValue(const StoreClock()),
        reminderNotifierProvider.overrideWithValue(GrantedReminderNotifier()),
      ],
    );
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(app.ClosetimoApp)),
    );
    final isar = await container.read(isarProvider.future);
    expect(isar.items.count(), 0, reason: 'App data must be empty');
    await seedStoreWardrobe(isar, _garments);
    await pumpUntilFound(tester, find.text('베이지 울 코트'));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  }

  Finder tab(String label) => find.text(label).last;

  /// 화면에 있는 사진이 모두 디코딩될 때까지 기다린다. 끝나지 않으면 빈 칸을 남기지 않고 실패한다.
  Future<void> imagesLoaded(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 800));
    final loading = find.byWidgetPredicate(
      (widget) => widget is RawImage && widget.image == null,
    );
    for (var i = 0; i < 50 && loading.evaluate().isNotEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(loading, findsNothing, reason: 'Images still loading');
    await tester.pumpAndSettle();
  }

  Future<void> shots(WidgetTester tester) async {
    Future<void> shot(String name) async {
      await imagesLoaded(tester);
      await takeShot(binding, tester, name);
    }

    await shot('home');
    await tester.tap(find.text('인디고 데님').first, warnIfMissed: false);
    await tester.tap(find.text('베이지 울 코트').first, warnIfMissed: false);
    await shot('home_selected');
    await tester.tap(tab('옷장'));
    await shot('wardrobe');
    await tester.tap(
      find.ancestor(
        of: find.text('케이블 니트'),
        matching: find.byType(GarmentTile),
      ),
    );
    await shot('detail');
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();
    await tester.tap(tab('세탁'));
    await shot('laundry');
    await tester.tap(find.text('모두 선택'));
    await shot('laundry_selected');
    await tester.tap(tab('설정'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch).first);
    await shot('settings');
    await tester.tap(tab('홈'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TopBarPlusAction));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '베이지 울 코트');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.tap(find.text('아우터'));
    await shot('add');
  }

  Future<void> video(WidgetTester tester) async {
    // 녹화 중 빈 칸이 보이지 않도록 나올 화면의 사진을 미리 불러 둔다.
    for (final label in ['옷장', '세탁', '홈']) {
      await tester.tap(tab(label));
      await imagesLoaded(tester);
    }
    binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
    binding.shouldPropagateDevicePointerEvents = true;
    Future<void> hold(int ms) => tester.pump(Duration(milliseconds: ms));
    // tester.tap은 화면에 십자선을 그리므로 기기 입력 경로로 직접 보낸다.
    void send(PointerEvent event) => binding.handlePointerEventForSource(event);
    var pointer = 900;
    Future<void> tap(Finder finder) async {
      final at = tester.getCenter(finder);
      final id = pointer++;
      send(PointerDownEvent(pointer: id, position: at));
      await hold(90);
      send(PointerUpEvent(pointer: id, position: at));
    }

    /// 화면 가운데에서 [dy]만큼 [ms] 동안 부드럽게 민다.
    Future<void> drag(double dy, int ms) async {
      final size = tester.view.physicalSize / tester.view.devicePixelRatio;
      final start = Offset(size.width / 2, size.height / 2 - dy / 2);
      final id = pointer++;
      final watch = Stopwatch()..start();
      var last = start;
      send(PointerDownEvent(pointer: id, position: start));
      while (watch.elapsedMilliseconds < ms) {
        await hold(16);
        final t = (watch.elapsedMilliseconds / ms).clamp(0.0, 1.0);
        final at = start + Offset(0, dy * Curves.easeInOut.transform(t));
        send(
          PointerMoveEvent(
            pointer: id,
            position: at,
            delta: at - last,
            timeStamp: watch.elapsed,
          ),
        );
        last = at;
      }
      send(
        PointerUpEvent(pointer: id, position: last, timeStamp: watch.elapsed),
      );
    }

    void mark(String name) =>
        debugPrint('STORE_MARK $name ${DateTime.now().millisecondsSinceEpoch}');

    // 호스트가 이 줄을 보고 화면 녹화를 시작한다.
    mark('ready');
    await hold(6000);
    mark('home');
    await hold(1200);
    await tap(find.text('인디고 데님').first);
    await hold(700);
    await tap(find.text('베이지 울 코트').first);
    await hold(1300);
    await tap(find.text('오늘 2벌 기록'));
    await hold(2300);
    mark('wardrobe');
    await tap(tab('옷장'));
    await hold(1500);
    await drag(-520, 1300);
    await hold(900);
    await drag(560, 900);
    await hold(700);
    mark('detail');
    await tap(
      find.ancestor(
        of: find.text('케이블 니트'),
        matching: find.byType(GarmentTile),
      ),
    );
    await hold(1500);
    await drag(-420, 1100);
    await hold(1700);
    await tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await hold(700);
    mark('laundry');
    await tap(tab('세탁'));
    await hold(1500);
    await tap(find.text('모두 선택'));
    await hold(1300);
    await tap(find.text('선택 항목 세탁 완료 처리'));
    await hold(3200);
    mark('end');
    await hold(1500);
    binding.shouldPropagateDevicePointerEvents = false;
  }

  testWidgets('store capture ($_mode)', (tester) async {
    await open(tester);
    await (_mode == 'video' ? video(tester) : shots(tester));
  }, timeout: const Timeout(Duration(minutes: 5)));
}
