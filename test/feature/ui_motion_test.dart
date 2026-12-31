// 2026-12-25 UI·모션 검토(docs/qa/reports/2026-12-25-ui-motion-review.md) 회귀 테스트.
//
// 셸·루트 Navigator가 얽힌 문제가 많아 실제 라우트 표(testApp)로 띄운다.

import 'dart:async';

import 'package:closetimo/app/theme/app_theme.dart';
import 'package:closetimo/app/theme/tokens.dart';
import 'package:closetimo/core/widgets/bottom_nav.dart';
import 'package:closetimo/core/widgets/primary_button.dart';
import 'package:closetimo/core/widgets/toast.dart';
import 'package:closetimo/core/widgets/top_bar.dart';
import 'package:closetimo/core/widgets/wear_record_sheet.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/user_preferences.dart';
import 'package:closetimo/features/add_item/add_item_screen.dart';
import 'package:closetimo/features/home/widgets/laundry_preview.dart';
import 'package:closetimo/features/laundry/widgets/basket_list.dart';
import 'package:closetimo/features/laundry/widgets/laundry_tile.dart';
import 'package:closetimo/features/wardrobe/selection/bulk_tag_action.dart';
import 'package:closetimo/features/wardrobe/selection/selection_action_bar.dart';
import 'package:closetimo/features/wardrobe/widgets/garment_tile.dart';
import 'package:closetimo/features/wardrobe/widgets/tag_filter_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/attribute_fakes.dart';
import '../support/l10n.dart';

const _frame = Duration(milliseconds: 16);

List<Item> _items(int n) => [
  for (var i = 1; i <= n; i++)
    testItem(i, '옷 $i', createdAt: DateTime(2026, 10, 1)),
];

FakePrefsRepo _startAt(BottomNavTab tab) =>
    FakePrefsRepo(UserPreferences(lastTab: tab.path));

Finder _tile(String name) =>
    find.ancestor(of: find.text(name), matching: find.byType(GarmentTile));

Finder _tab(BottomNavTab tab) => find.descendant(
  of: find.byType(BottomNav),
  matching: find.text(tab.labelOf(koL10n)),
);

/// 시스템 뒤로 가기가 앱 종료로 이어진 횟수를 센다.
List<String> _recordExits(WidgetTester tester) {
  final exits = <String>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'SystemNavigator.pop') exits.add(call.method);
    return null;
  });
  addTearDown(
    () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
  );
  return exits;
}

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

/// 컨트롤이 연속 프레임에서 한 번에 움직인 최대 거리.
Future<double> _maxStep(WidgetTester tester, Finder target) async {
  var last = tester.getTopLeft(target).dy;
  var max = 0.0;
  for (var i = 0; i < 30; i++) {
    await tester.pump(_frame);
    final now = tester.getTopLeft(target).dy;
    if ((now - last).abs() > max) max = (now - last).abs();
    last = now;
  }
  return max;
}

class _LiveLaundryRepo extends FakeLaundryRepo {
  _LiveLaundryRepo(List<Item> items) : _items = [...items];

  List<Item> _items;
  final _changes = StreamController<List<Item>>.broadcast();

  @override
  Stream<List<Item>> watchBasket() async* {
    yield _items;
    yield* _changes.stream;
  }

  @override
  Future<int> completeWashFor(List<int> itemIds) async {
    _items = [
      for (final i in _items)
        if (!itemIds.contains(i.id)) i,
    ];
    _changes.add(_items);
    return itemIds.length;
  }
}

void main() {
  group('M-01 선택 모드 뒤로 가기(셸 라우터)', () {
    testWidgets('선택만 끝내고 앱을 닫지 않는다', (tester) async {
      phoneViewport(tester);
      final exits = _recordExits(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(4)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      await tester.longPress(_tile('옷 1'));
      await tester.pumpAndSettle();
      expect(find.byType(SelectionActionBar), findsOneWidget);

      await _back(tester);
      expect(find.byType(SelectionActionBar), findsNothing);
      expect(exits, isEmpty);

      // 선택 모드가 아니면 평소처럼 앱을 닫는다.
      await _back(tester);
      expect(exits, hasLength(1));
    });

    testWidgets('시트가 떠 있으면 시트를 먼저 닫고 선택은 유지한다', (tester) async {
      phoneViewport(tester);
      final exits = _recordExits(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(4)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      await tester.longPress(_tile('옷 1'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('착용 기록'));
      await tester.pumpAndSettle();
      expect(find.byType(WearRecordSheet), findsOneWidget);

      await _back(tester);
      expect(find.byType(WearRecordSheet), findsNothing);
      expect(find.byType(SelectionActionBar), findsOneWidget);
      expect(exits, isEmpty);
    });

    testWidgets('다른 탭에서는 보이지 않는 선택을 건드리지 않는다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(4)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      await tester.longPress(_tile('옷 1'));
      await tester.pumpAndSettle();
      await tester.tap(_tab(BottomNavTab.settings));
      await tester.pumpAndSettle();
      await _back(tester);
      await tester.tap(_tab(BottomNavTab.wardrobe));
      await tester.pumpAndSettle();
      expect(find.byType(SelectionActionBar), findsOneWidget);
    });
  });

  testWidgets('M-02: 키보드가 열려도 하단 버튼이 입력 중인 칸을 가리지 않는다', (tester) async {
    phoneViewport(tester);
    await tester.pumpWidget(testApp(items: FakeItemRepo()));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('옷 등록').first);
    await tester.pumpAndSettle();

    Future<void> expectClear(Finder field) async {
      await tester.showKeyboard(field);
      tester.view.viewInsets = const FakeViewPadding(bottom: 300 * 2.8125);
      await tester.pumpAndSettle();
      final bar = tester.getRect(find.widgetWithText(PrimaryButton, '등록하기'));
      expect(tester.getRect(field).bottom, lessThanOrEqualTo(bar.top));
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
    }

    await expectClear(find.widgetWithText(TextField, '예) 베이지 울 코트'));
    final header = find.text('추가 정보 (선택)');
    await tester.ensureVisible(header);
    await tester.tap(header);
    await tester.pumpAndSettle();
    await expectClear(find.widgetWithText(TextField, '예) ZARA'));
  });

  group('M-03 누름 반응', () {
    Future<Uint8List> pixels(WidgetTester tester) async {
      final bytes = await tester.runAsync(() async {
        final image = await captureImage(
          tester.element(find.byType(MaterialApp)),
        );
        final data = await image.toByteData();
        image.dispose();
        return data!.buffer.asUint8List();
      });
      return bytes!;
    }

    /// 누르는 동안 화면에 눈에 띄는 변화가 생기는지 본다.
    Future<void> expectReacts(WidgetTester tester, Finder target) async {
      final before = await pixels(tester);
      final gesture = await tester.startGesture(tester.getCenter(target));
      // 스크롤 안에서는 누름 판정이 100ms 늦게 온다.
      await tester.pump(const Duration(milliseconds: 110));
      await tester.pump(ClosetimoMotion.press);
      final after = await pixels(tester);
      var changed = 0;
      for (var i = 0; i < before.length; i += 4) {
        if ((before[i] - after[i]).abs() >= 8) changed++;
      }
      expect(changed, greaterThan(1000), reason: '$target');
      await gesture.cancel();
      await tester.pumpAndSettle();
    }

    testWidgets('하단 탭·옷 타일·칩이 눌리는 동안 달라진다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(4)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      await expectReacts(tester, _tab(BottomNavTab.home));
      await expectReacts(tester, _tile('옷 1'));
      await expectReacts(tester, find.text('입을 수 있음'));
    });

    testWidgets('세탁 행·체크가 눌리는 동안 달라진다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(),
          laundry: FakeLaundryRepo(_items(2)),
          prefs: _startAt(BottomNavTab.laundry),
        ),
      );
      await tester.pumpAndSettle();
      await expectReacts(tester, find.text('옷 1'));
      await expectReacts(
        tester,
        find.byKey(const ValueKey('laundryCheckVisual')).first,
      );
    });
  });

  testWidgets('M-04: 시트가 열려 있으면 하단 탭이 눌리지 않는다', (tester) async {
    phoneViewport(tester);
    final exits = _recordExits(tester);
    await tester.pumpWidget(
      testApp(
        items: FakeItemRepo(_items(4)),
        prefs: _startAt(BottomNavTab.wardrobe),
      ),
    );
    await tester.pumpAndSettle();
    final settings = tester.getCenter(_tab(BottomNavTab.settings));
    await tester.tap(find.byTooltip('상세 필터'));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    await tester.tapAt(settings);
    await tester.pumpAndSettle();
    expect(currentLocation(tester).path, BottomNavTab.wardrobe.path);

    if (find.byType(BottomSheet).evaluate().isNotEmpty) await _back(tester);
    expect(find.byType(BottomSheet), findsNothing);
    expect(exits, isEmpty);
  });

  testWidgets('M-04: 정렬 메뉴가 열려 있으면 하단 탭이 눌리지 않는다', (tester) async {
    phoneViewport(tester);
    final exits = _recordExits(tester);
    await tester.pumpWidget(
      testApp(
        items: FakeItemRepo(_items(4)),
        prefs: _startAt(BottomNavTab.wardrobe),
      ),
    );
    await tester.pumpAndSettle();
    final settings = tester.getCenter(_tab(BottomNavTab.settings));
    await tester.tap(find.byTooltip('정렬 방식 선택'));
    await tester.pumpAndSettle();
    expect(find.text('정렬: 최근 착용순'), findsOneWidget);
    await tester.tapAt(settings);
    await tester.pumpAndSettle();
    expect(currentLocation(tester).path, BottomNavTab.wardrobe.path);
    expect(find.text('정렬: 최근 착용순'), findsNothing);

    // 시스템 뒤로 가기는 메뉴만 닫고, 고르면 버튼에 반영된다.
    await tester.tap(find.byTooltip('정렬 방식 선택'));
    await tester.pumpAndSettle();
    await _back(tester);
    expect(exits, isEmpty);
    await tester.tap(find.byTooltip('정렬 방식 선택'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('정렬: 최근 착용순'));
    await tester.pumpAndSettle();
    expect(find.text('최근 착용순'), findsOneWidget);
  });

  testWidgets('M-04: 옷장 시트의 하단 버튼이 내비게이션 바에 가리지 않는다', (tester) async {
    phoneViewport(tester);
    const bar = 48.0;
    tester.view.padding = FakeViewPadding(
      bottom: bar * tester.view.devicePixelRatio,
    );
    tester.view.viewPadding = tester.view.padding;
    await tester.pumpWidget(
      testApp(
        items: FakeItemRepo(_items(4)),
        prefs: _startAt(BottomNavTab.wardrobe),
      ),
    );
    await tester.pumpAndSettle();
    final limit =
        tester.view.physicalSize.height / tester.view.devicePixelRatio - bar;
    final apply = find.descendant(
      of: find.byType(BottomSheet),
      matching: find.byType(PrimaryButton),
    );

    await tester.tap(find.byTooltip('상세 필터'));
    await tester.pumpAndSettle();
    expect(tester.getRect(apply).bottom, lessThanOrEqualTo(limit));
    await _back(tester);

    unawaited(
      showTagFilterSheet(
        tester.element(_tile('옷 1')),
        usages: const [],
        selected: {'회사'},
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.getRect(apply).bottom, lessThanOrEqualTo(limit));
    await _back(tester);

    await tester.longPress(_tile('옷 1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('태그').hitTestable().last);
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.byType(BulkTagSheet)).bottom,
      lessThanOrEqualTo(limit),
    );
  });

  testWidgets('M-05: 화면 아래쪽 옷을 길게 눌러도 고른 옷이 계속 보인다', (tester) async {
    phoneViewport(tester);
    await tester.pumpWidget(
      testApp(
        items: FakeItemRepo(_items(12)),
        prefs: _startAt(BottomNavTab.wardrobe),
      ),
    );
    await tester.pumpAndSettle();
    // 선택 바가 덮을 위치로 타일을 옮긴다.
    final viewport = tester.getRect(find.byType(CustomScrollView));
    final tile = _tile('옷 5');
    await tester.scrollUntilVisible(
      tile,
      200,
      scrollable: find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await Scrollable.ensureVisible(tester.element(tile), alignment: 1);
    await tester.pumpAndSettle();
    expect(tester.getRect(tile).bottom, closeTo(viewport.bottom, 1));

    await tester.longPress(tile);
    // 바는 한 프레임에 나타나지 않고 올라온다.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    final rising = tester.getSize(find.byType(CustomScrollView)).height;
    expect(rising, lessThan(viewport.height));
    await tester.pumpAndSettle();
    expect(
      tester.getSize(find.byType(CustomScrollView)).height,
      lessThan(rising),
    );
    final bar = tester.getRect(find.byType(SelectionActionBar));
    expect(bar.height, lessThan(135));
    expect(tester.getRect(tile).bottom, lessThanOrEqualTo(bar.top + 1));
  });

  group('M-06 토스트', () {
    Future<BuildContext> pumpHost(WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(theme: buildClosetimoTheme(), home: const Scaffold()),
      );
      return tester.element(find.byType(Scaffold));
    }

    testWidgets('첫 프레임 전에 닫거나 바꿔도 토스트가 남지 않는다', (tester) async {
      final context = await pumpHost(tester);
      showClosetimoToast(context, '기록', actionLabel: '실행 취소', onAction: () {});
      dismissActionToast();
      await tester.pump();
      expect(find.text('실행 취소'), findsNothing);

      showClosetimoToast(context, '첫째');
      showClosetimoToast(context, '둘째');
      await tester.pump();
      expect(find.text('첫째'), findsNothing);
      expect(find.text('둘째'), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(find.text('둘째'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('사라지는 중에 닫아도 두 번 제거하지 않는다', (tester) async {
      final context = await pumpHost(tester);
      showClosetimoToast(context, '기록', actionLabel: '실행 취소', onAction: () {});
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));
      // 페이드가 끝나는 프레임까지 매 프레임 닫기를 시도한다.
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        dismissActionToast();
      }
      await tester.pumpAndSettle();
      expect(find.text('실행 취소'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('새 토스트가 이전 토스트를 대체한다', (tester) async {
      late BuildContext context;
      await tester.pumpWidget(
        MaterialApp(
          theme: buildClosetimoTheme(),
          home: Builder(
            builder: (c) {
              context = c;
              return const Scaffold();
            },
          ),
        ),
      );
      showClosetimoToast(context, '첫째');
      await tester.pump(const Duration(milliseconds: 300));
      showClosetimoToast(context, '둘째');
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('첫째'), findsNothing);
      expect(find.text('둘째'), findsOneWidget);
      // 첫 토스트의 타이머가 둘째를 지우지 않는다.
      await tester.pump(const Duration(milliseconds: 1600));
      expect(find.text('둘째'), findsOneWidget);
      await drainToasts(tester);
      expect(find.text('둘째'), findsNothing);
    });

    testWidgets('탭 화면에서 하단 탭 바로 위에 뜬다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(4)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('옷 1 빠른 동작'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('세탁 바구니에 담기'));
      await tester.pumpAndSettle();
      final toast = tester.getRect(find.text('세탁 바구니에 담겼어요'));
      final nav = tester.getRect(_tab(BottomNavTab.home));
      expect(toast.bottom, lessThan(nav.top));
      expect(nav.top - toast.bottom, lessThan(80));
      await drainToasts(tester);
    });
  });

  testWidgets('M-06: 실행 취소 토스트는 새 화면이 열리면 닫혀 버튼을 막지 않는다', (tester) async {
    phoneViewport(tester);
    await tester.pumpWidget(
      testApp(
        items: FakeItemRepo(_items(4)),
        events: RecordingEventRepo(),
        prefs: _startAt(BottomNavTab.wardrobe),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('옷 1 빠른 동작'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('착용 기록'));
    await tester.pumpAndSettle();
    expect(find.text('실행 취소'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('옷 등록').hitTestable());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AddItemScreen), findsOneWidget);
    expect(find.text('실행 취소'), findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('M-06: 실행 취소 토스트는 탭을 바꾸면 닫힌다', (tester) async {
    phoneViewport(tester);
    await tester.pumpWidget(
      testApp(
        items: FakeItemRepo(_items(4)),
        events: RecordingEventRepo(),
        prefs: _startAt(BottomNavTab.wardrobe),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('옷 1 빠른 동작'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('착용 기록'));
    await tester.pumpAndSettle();
    expect(find.text('실행 취소'), findsOneWidget);
    await tester.tap(_tab(BottomNavTab.settings));
    await tester.pump();
    await tester.pump();
    expect(find.text('실행 취소'), findsNothing);
    await tester.pumpAndSettle();
    expect(currentLocation(tester).path, BottomNavTab.settings.path);
  });

  testWidgets('M-06: 실행 취소 토스트는 선택 모드에 들어가면 닫혀 선택 바를 막지 않는다', (tester) async {
    phoneViewport(tester);
    await tester.pumpWidget(
      testApp(
        items: FakeItemRepo(_items(4)),
        events: RecordingEventRepo(),
        prefs: _startAt(BottomNavTab.wardrobe),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('옷 1 빠른 동작'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('착용 기록'));
    await tester.pumpAndSettle();
    expect(find.text('실행 취소'), findsOneWidget);
    await tester.longPress(find.text('옷 1'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(SelectionActionBar), findsOneWidget);
    expect(find.text('실행 취소'), findsNothing);
    expect(find.text('바구니에 담기').hitTestable(), findsOneWidget);
    await tester.pumpAndSettle();
  });

  group('M-07 내용 변화가 이어진다', () {
    testWidgets('홈에서 옷을 고르면 아래 내용이 나눠서 움직인다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(testApp(items: FakeItemRepo(_items(4))));
      await tester.pumpAndSettle();
      final below = find.byType(LaundryPreview);
      final start = tester.getTopLeft(below).dy;
      await tester.tapAt(tester.getCenter(find.text('옷 1')));
      final step = await _maxStep(tester, below);
      final moved = tester.getTopLeft(below).dy - start;
      expect(moved, greaterThan(40));
      expect(step, lessThan(moved / 2));
    });

    testWidgets("'입을 수 있음'을 켜면 목록이 나눠서 움직인다", (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(4)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      final grid = _tile('옷 1');
      final start = tester.getTopLeft(grid).dy;
      await tester.tap(find.text('입을 수 있음'));
      final step = await _maxStep(tester, grid);
      final moved = tester.getTopLeft(grid).dy - start;
      expect(moved, greaterThan(60));
      expect(step, lessThan(moved / 2));
    });

    testWidgets('세탁 완료한 옷은 접히며 사라지고 다음 옷이 이어서 올라온다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(),
          laundry: _LiveLaundryRepo(_items(3)),
          prefs: _startAt(BottomNavTab.laundry),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('옷 1 선택'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('선택 항목 세탁 완료 처리'));
      await tester.pump();
      await tester.pump(_frame);
      expect(find.text('옷 1'), findsOneWidget);
      expect(find.text('세탁 대기 2점'), findsOneWidget);
      final next = find.ancestor(
        of: find.text('옷 2'),
        matching: find.byType(LaundryTile),
      );
      final height = tester.getSize(next).height;
      expect(await _maxStep(tester, next), lessThan(height / 2));
      await tester.pumpAndSettle();
      expect(find.text('옷 1'), findsNothing);
      await drainToasts(tester);
    });

    testWidgets('마지막 옷까지 완료하면 빈 상태로 끝난다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(),
          laundry: _LiveLaundryRepo(_items(2)),
          prefs: _startAt(BottomNavTab.laundry),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('모두 선택'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('선택 항목 세탁 완료 처리'));
      await tester.pumpAndSettle();
      expect(find.byType(LaundryTile), findsNothing);
      expect(find.text('세탁할 옷이 없어요.'), findsOneWidget);
      await drainToasts(tester);
    });

    testWidgets('정리하기는 카드를 밀어 넘기고 새 카드는 맨 위에서 시작한다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo([
            testItem(1, '가', category: Category.uncategorized),
            testItem(2, '나', category: Category.uncategorized),
          ]),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('정리 대기 2벌'));
      await tester.pumpAndSettle();
      await tester.drag(
        find.byKey(const ValueKey('sort-card-1')),
        const Offset(0, -300),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('나중에'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      expect(find.byKey(const ValueKey('sort-card-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('sort-card-2')), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('sort-card-1')), findsNothing);
      expect(
        find.byKey(const ValueKey('sort-photo-2')).hitTestable(),
        findsOneWidget,
      );
    });
  });

  testWidgets('M-08: 타일 빠른 착용 기록을 실행 취소할 수 있다', (tester) async {
    phoneViewport(tester);
    final events = RecordingEventRepo();
    await tester.pumpWidget(
      testApp(
        items: FakeItemRepo(_items(4)),
        events: events,
        prefs: _startAt(BottomNavTab.wardrobe),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('옷 1 빠른 동작'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('착용 기록'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('실행 취소'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(events.undone, [
      [1],
    ]);
    expect(find.text('착용 기록을 취소했어요'), findsOneWidget);
    await drainToasts(tester);
  });

  group('M-09 맨 위로', () {
    testWidgets('현재 탭을 다시 누르거나 상태바를 누르면 올라간다', (tester) async {
      phoneViewport(tester);
      tester.view.padding = const FakeViewPadding(top: 67.5);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(20)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      final title = find.text('내 옷장');

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
      await tester.pumpAndSettle();
      expect(title, findsNothing);
      await tester.tap(_tab(BottomNavTab.wardrobe));
      await tester.pumpAndSettle();
      expect(title, findsOneWidget);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
      await tester.pumpAndSettle();
      expect(title, findsNothing);
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        SystemChannels.statusBar.name,
        SystemChannels.statusBar.codec.encodeMethodCall(
          const MethodCall('handleScrollToTop'),
        ),
        (_) {},
      );
      await tester.pumpAndSettle();
      expect(title, findsOneWidget);
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

    testWidgets('현재 탭을 다시 눌러도 필터·검색어·선택은 그대로다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(20)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('상의').first);
      await tester.pumpAndSettle();
      final filtered = currentLocation(tester);
      expect(filtered.queryParameters, {'category': 'top'});
      await tester.enterText(find.byType(TextField).first, '옷');
      await tester.pumpAndSettle();
      final tile = find.byType(GarmentTile).first;
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.longPress(tile);
      await tester.pumpAndSettle();
      expect(find.byType(SelectionActionBar), findsOneWidget);

      await tester.tap(_tab(BottomNavTab.wardrobe));
      await tester.pumpAndSettle();
      expect(currentLocation(tester), filtered);
      expect(find.widgetWithText(TextField, '옷'), findsOneWidget);
      expect(find.byType(SelectionActionBar), findsOneWidget);
    });

    testWidgets('탭을 오가면 각 탭의 스크롤 위치는 유지된다', (tester) async {
      phoneViewport(tester);
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(_items(20)),
          prefs: _startAt(BottomNavTab.wardrobe),
        ),
      );
      await tester.pumpAndSettle();
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
      await tester.pumpAndSettle();
      await tester.tap(_tab(BottomNavTab.settings));
      await tester.pumpAndSettle();
      await tester.tap(_tab(BottomNavTab.wardrobe));
      await tester.pumpAndSettle();
      expect(find.text('내 옷장'), findsNothing);
    });
  });

  testWidgets('M-10: 동작 줄이기면 등록 화면이 이동 없이 나타난다', (tester) async {
    phoneViewport(tester);
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(reduceMotion: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pumpWidget(testApp(items: FakeItemRepo(_items(4))));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('옷 등록').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.getTopLeft(find.byType(AddItemScreen)).dy, 0);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('뒤로 가기'));
    await tester.pumpAndSettle();

    // 펼침도 한 번에 끝난다.
    final below = find.byType(LaundryPreview);
    await tester.tapAt(tester.getCenter(find.text('옷 1')));
    await tester.pump();
    final settled = tester.getTopLeft(below).dy;
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(below).dy, settled);
  });

  testWidgets('M-11: 하단 탭 사이에 반응 없는 틈이 없다', (tester) async {
    BottomNavTab? tapped;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildClosetimoTheme(),
        home: Scaffold(
          bottomNavigationBar: BottomNav(
            current: BottomNavTab.home,
            onTap: (t) => tapped = t,
          ),
        ),
      ),
    );
    final home = tester.getCenter(find.text(BottomNavTab.home.labelOf(koL10n)));
    final wardrobe = tester.getCenter(
      find.text(BottomNavTab.wardrobe.labelOf(koL10n)),
    );
    final gap = wardrobe.dx - home.dx;
    for (final (ratio, tab) in [
      (0.45, BottomNavTab.home),
      (0.55, BottomNavTab.wardrobe),
    ]) {
      tapped = null;
      await tester.tapAt(Offset(home.dx + gap * ratio, home.dy));
      expect(tapped, tab);
    }
  });

  testWidgets('M-15: 상단바 높이는 우측 버튼이 없어도 같다', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Column(
          children: [
            const TopBar(key: ValueKey('plain')),
            TopBar(
              key: const ValueKey('plus'),
              rightSlot: TopBarPlusAction(onTap: () {}),
            ),
          ].map((w) => Material(child: w)).toList(),
        ),
      ),
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('plain'))).height,
      tester.getSize(find.byKey(const ValueKey('plus'))).height,
    );
  });

  testWidgets('M-16: 착용 시트는 키보드를 먼저 띄우지 않는다', (tester) async {
    phoneViewport(tester);
    await tester.pumpWidget(testApp(items: FakeItemRepo(_items(4))));
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getCenter(find.text('옷 1')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('날짜·메모'));
    await tester.pumpAndSettle();
    expect(find.byType(WearRecordSheet), findsOneWidget);
    expect(tester.testTextInput.isVisible, isFalse);
  });

  test('나가는 항목은 원래 자리 근처에 남는다', () {
    final a = testItem(1, 'a'), b = testItem(2, 'b'), c = testItem(3, 'c');
    final d = testItem(4, 'd');
    List<int> ids(List<Item> l) => [for (final i in l) i.id];
    expect(ids(mergeLeavingItems([a, b, c], [c])), [1, 2, 3]);
    expect(ids(mergeLeavingItems([a, b, c], [a, c, d])), [1, 2, 3, 4]);
    expect(ids(mergeLeavingItems([a, b], [])), [1, 2]);
    expect(ids(mergeLeavingItems([a], [a, b])), [1, 2]);
  });
}
