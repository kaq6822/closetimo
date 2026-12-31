// 007 — 지원하는 모든 언어로 주요 화면을 그려 넘침·예외·한국어 잔존을 잡는다.
//
// 번역 길이는 언어마다 크게 다르므로 좁은 휴대폰 폭(360dp)에서 실제 앱 폰트로 확인한다.

import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/item_tags.dart';
import 'package:closetimo/data/providers/app_providers.dart';
import 'package:closetimo/data/repositories/archive_repository.dart';
import 'package:closetimo/features/home/home_screen.dart';
import 'package:closetimo/features/wardrobe/widgets/garment_tile.dart';
import 'package:closetimo/core/widgets/bottom_nav.dart';
import 'package:closetimo/core/widgets/soft_button.dart';
import 'package:closetimo/core/widgets/status_label.dart';
import 'package:closetimo/core/widgets/wear_record_sheet.dart';
import 'package:closetimo/features/add_item/widgets/wash_cycle_stepper.dart';
import 'package:closetimo/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../support/attribute_fakes.dart';
import '../support/l10n.dart';
import '../widget/golden_harness.dart';

class _FakeArchiveRepo implements ArchiveRepository {
  @override
  Stream<List<Item>> watchArchived() => Stream.value([
    testItem(9, 'Item 9')
      ..archivedAt = DateTime(2026, 10, 1)
      ..archiveReason = ArchiveReason.noLongerOwned,
  ]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  setUpAll(loadGoldenFonts);

  List<Item> items() => [
    testItem(
      1,
      'Item 1',
      subType: 'knit',
      colors: ['black', 'skyblue'],
      seasons: [Season.winter, Season.autumn],
      careMethod: CareMethod.handWash,
      lastWornAt: DateTime(2026, 10, 20),
      totalWears: 12,
      inLaundry: true,
    ),
    testItem(2, 'Item 2', category: Category.uncategorized)
      ..status = ItemStatus.dirty,
    testItem(3, 'Item 3', category: Category.outer, subType: 'padding'),
  ];

  /// 화면에 보이는 모든 문구.
  Iterable<String> texts() => find
      .byType(RichText)
      .evaluate()
      .map((e) => (e.widget as RichText).text.toPlainText());

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('${locale.toLanguageTag()} 주요 화면이 넘치지 않는다', (tester) async {
      tester.view
        ..physicalSize = const Size(360, 740)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final all = items();
      await tester.pumpWidget(
        testApp(
          items: FakeItemRepo(all),
          laundry: FakeLaundryRepo([all.first]),
          locale: locale,
          extra: [
            archiveRepositoryProvider.overrideWithValue(_FakeArchiveRepo()),
            tagUsageProvider.overrideWith(
              (ref) => Stream.value(const [
                TagUsage(name: 'tag', itemCount: 3, activeItemCount: 3),
              ]),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      final failures = <String>[];
      void check(String where) {
        final error = tester.takeException();
        if (error != null) {
          failures.add('$where: ${error.toString().split('\n').first}');
        }
        if (locale == baseLocale) return;
        failures.addAll(
          texts()
              .where((t) => RegExp('[가-힣]').hasMatch(t))
              .map((t) => '$where untranslated: $t'),
        );
      }

      final router = GoRouter.of(tester.element(find.byType(HomeScreen)));
      for (final path in [
        '/home',
        '/wardrobe',
        '/laundry',
        '/settings',
        '/item/1',
        '/add-item',
        '/sort-items',
        '/archive',
        '/tags',
      ]) {
        router.go(path);
        await tester.pumpAndSettle();
        check(path);
      }

      // 탭 라벨은 모두 한 줄이고, 타일의 상태 배지는 메뉴 버튼에 가리지 않는다. 가려져도
      // 넘침 오류가 나지 않으므로 위치로 확인한다.
      router.go('/wardrobe');
      await tester.pumpAndSettle();
      final navLabels = find.descendant(
        of: find.byType(BottomNav),
        matching: find.byType(RichText),
      );
      for (final e in navLabels.evaluate()) {
        final box = e.renderObject! as RenderParagraph;
        if (box.text.toPlainText().runes.length < 2) continue; // 아이콘
        expect(box.size.height, lessThan(20), reason: box.text.toPlainText());
      }
      expect(find.byType(StatusLabel), findsWidgets);
      for (final e in find.byType(GarmentTile).evaluate()) {
        final tile = find.byWidget(e.widget);
        final badge = find.descendant(
          of: tile,
          matching: find.byType(StatusLabel),
        );
        if (badge.evaluate().isEmpty) continue;
        final menu = find.descendant(
          of: tile,
          matching: find.byWidgetPredicate((w) => w is PopupMenuButton),
        );
        expect(
          tester.getRect(badge).overlaps(tester.getRect(menu)),
          isFalse,
          reason: 'status badge is covered by the menu',
        );
      }

      // 폭이 좁은 조작부: 상세 필터 시트, 선택 바, 착용 기록 시트.
      final l = lookupAppLocalizations(locale);
      router.go('/wardrobe');
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(l.detailFilter));
      await tester.pumpAndSettle();
      check('detail filter');
      await tester.tapAt(const Offset(180, 10)); // 시트 바깥
      await tester.pumpAndSettle();
      await tester.longPress(find.byType(GarmentTile).first);
      await tester.pumpAndSettle();
      check('selection bar');
      router.go('/item/1');
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.logWear));
      await tester.pumpAndSettle();
      check('wear sheet');
      expect(failures, isEmpty);
    });
  }

  // 옷 상세 버튼, 등록 폼 스테퍼, 여러 벌 착용 기록 시트. 큰 글꼴에서 긴 번역이 버튼을 밀어냈다.
  testWidgets('모든 언어에서 조작부가 좁은 화면·큰 글꼴에 넘치지 않는다', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final failures = <String>[];
    for (final locale in AppLocalizations.supportedLocales) {
      final l = lookupAppLocalizations(locale);
      Future<void> check(
        String where,
        double width,
        double scale,
        Widget child,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        await tester.pumpWidget(
          MaterialApp(
            key: UniqueKey(),
            theme: buildClosetimoTheme(),
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: MediaQuery.withClampedTextScaling(
              minScaleFactor: scale,
              maxScaleFactor: scale,
              child: Scaffold(body: child),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final error = tester.takeException();
        if (error != null) {
          failures.add('$locale $where: ${error.toString().split('\n').first}');
        }
      }

      await check(
        'stepper',
        320,
        2,
        WashCycleStepper(value: 5, onChanged: (_) {}),
      );
      for (final label in [l.laundryBasket, l.removeFromBasketShort]) {
        await check(
          label,
          320,
          2,
          SoftButton(
            label: label,
            leading: const Icon(Icons.local_laundry_service_rounded),
            onPressed: () {},
          ),
        );
      }
      for (final scale in [1.0, 1.3]) {
        await check(
          'wear sheet x$scale',
          360,
          scale,
          WearRecordSheet(today: DateTime(2026, 11, 2), count: 25),
        );
      }
    }
    expect(failures, isEmpty);
  });

  // 실기기(iPhone 15 Pro, 393dp)에서 정렬 버튼이 잘려 화살표가 보이지 않던 언어가 있었다.
  testWidgets('393dp 폭에서 정렬 버튼이 화면 안에 다 보인다', (tester) async {
    tester.view
      ..physicalSize = const Size(393, 852)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final clipped = <String>[];
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        testApp(items: FakeItemRepo(items()), locale: locale),
      );
      await tester.pumpAndSettle();
      GoRouter.of(tester.element(find.byType(HomeScreen))).go('/wardrobe');
      await tester.pumpAndSettle();
      final arrow = tester.getRect(
        find.byIcon(Icons.keyboard_arrow_down_rounded),
      );
      if (arrow.left < 0 || arrow.right > 393) {
        clipped.add('${locale.toLanguageTag()} $arrow');
      }
      await tester.pumpWidget(const SizedBox.shrink());
    }
    expect(clipped, isEmpty);
  });

  testWidgets('아랍어·히브리어는 오른쪽에서 왼쪽으로 배치한다', (tester) async {
    for (final code in ['ar', 'he']) {
      await tester.pumpWidget(
        testApp(items: FakeItemRepo(items()), locale: Locale(code)),
      );
      await tester.pumpAndSettle();
      expect(
        Directionality.of(tester.element(find.byType(HomeScreen))),
        TextDirection.rtl,
      );
      // 숫자 비율은 뒤집히지 않는다("0 /5").
      GoRouter.of(tester.element(find.byType(HomeScreen))).go('/item/1');
      await tester.pumpAndSettle();
      final ratio = tester.widget<RichText>(
        find.byWidgetPredicate(
          (w) => w is RichText && w.text.toPlainText() == '0 /5',
        ),
      );
      expect(ratio.textDirection, TextDirection.ltr);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });
}
