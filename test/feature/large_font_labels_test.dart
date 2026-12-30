// #19 — 큰 글꼴(텍스트 배율 2.0)에서 짧은 라벨이 단어 중간에서 줄바꿈되지 않는지
// 검증한다(QA F-09: "MACHI/NE"). 칩·관리 방법 타일·상태 라벨·옷 타일 메타 라벨.

import 'package:closetimo/app/theme/app_theme.dart';
import 'package:closetimo/core/persistence/image_store.dart';
import 'package:closetimo/core/widgets/chip_filter.dart';
import 'package:closetimo/core/widgets/status_label.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/item_filter.dart';
import 'package:closetimo/data/repositories/item_repository.dart';
import 'package:closetimo/features/add_item/widgets/care_method_picker.dart';
import 'package:closetimo/features/wardrobe/selection/selection_action_bar.dart';
import 'package:closetimo/features/wardrobe/widgets/garment_tile.dart';
import 'package:closetimo/features/wardrobe/widgets/wardrobe_filter_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import '../support/l10n.dart';

/// 좁은 휴대폰(320dp)에서 텍스트 배율 2.0으로 [child]를 띄운다.
Future<void> _pumpLarge(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(960, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [imageStoreProvider.overrideWithValue(ImageStore())],
      child: MaterialApp(
        theme: buildClosetimoTheme(),
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: 2,
          maxScaleFactor: 2,
          child: Scaffold(body: child),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// [text]를 그리는 문단의 줄 수.
int _lineCount(WidgetTester tester, String text) {
  final paragraph = tester.renderObject<RenderParagraph>(find.text(text));
  final boxes = paragraph.getBoxesForSelection(
    TextSelection(baseOffset: 0, extentOffset: text.length),
  );
  return boxes.map((b) => b.top.round()).toSet().length;
}

void main() {
  testWidgets('관리 방법 타일 라벨은 한 줄을 유지한다', (tester) async {
    await _pumpLarge(
      tester,
      Padding(
        padding: const EdgeInsets.all(24),
        child: CareMethodPicker(
          value: CareMethod.unspecified,
          onChanged: (_) {},
        ),
      ),
    );
    for (final m in CareMethod.values) {
      expect(
        _lineCount(tester, m.labelOf(koL10n)),
        1,
        reason: m.labelOf(koL10n),
      );
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('필터 칩과 상태 라벨은 한 줄을 유지한다', (tester) async {
    await _pumpLarge(
      tester,
      const Wrap(
        children: [
          ChipFilter(label: '입을 수 있음', active: false, onTap: _noop),
          ChipFilter(label: '액세서리', active: true, onTap: _noop),
          StatusLabel(variant: StatusLabelVariant.dirty),
        ],
      ),
    );
    expect(_lineCount(tester, '입을 수 있음'), 1);
    expect(_lineCount(tester, '액세서리'), 1);
    expect(_lineCount(tester, '세탁 필요'), 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('옷 타일 메타 라벨은 단어 중간에서 끊기지 않는다', (tester) async {
    final item = Item(
      name: '울 코트',
      category: Category.outer,
      washCycle: 5,
      createdAt: DateTime(2026, 10, 1),
    )..id = 1;
    await _pumpLarge(
      tester,
      Align(
        alignment: Alignment.topLeft,
        // 320dp 화면 2열 그리드의 타일 폭·높이.
        child: SizedBox(
          width: 139,
          height: 300,
          child: GarmentTile(item: item),
        ),
      ),
    );
    expect(_lineCount(tester, '착용 횟수'), 1);
    expect(_lineCount(tester, '마지막 세탁'), 1);
  });

  testWidgets('선택 바는 320dp·큰 글꼴에서도 넘치지 않고 액션이 한 줄이다', (tester) async {
    await _pumpLarge(
      tester,
      const Align(
        alignment: Alignment.bottomCenter,
        child: SelectionActionBar(
          count: 12,
          filterSummary: '상의 · 입을 수 있음',
          onSelectAll: _noop,
          onClear: _noop,
          onExit: _noop,
          actions: [
            SelectionAction(
              label: '바구니에 담기',
              icon: Icons.local_laundry_service_outlined,
              onPressed: _noop,
            ),
            SelectionAction(
              label: '착용 기록',
              icon: Icons.checkroom_rounded,
              onPressed: _noop,
            ),
            SelectionAction(
              label: '태그',
              icon: Icons.sell_outlined,
              onPressed: _noop,
            ),
          ],
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    // 버튼을 축소하면 터치 영역도 함께 줄어든다(FR-024a).
    for (final label in ['모두 선택', '선택 초기화']) {
      final button = tester.getRect(find.widgetWithText(TextButton, label));
      expect(button.height, greaterThanOrEqualTo(48), reason: label);
      expect(button.right, lessThanOrEqualTo(320), reason: label);
    }
    expect(
      tester.getCenter(find.text('바구니에 담기')).dy,
      closeTo(tester.getCenter(find.text('태그')).dy, 1),
    );
  });

  testWidgets('옷장 정렬 버튼은 320dp·큰 글꼴에서도 찌그러지지 않고 눌린다', (tester) async {
    final search = TextEditingController();
    addTearDown(search.dispose);
    WardrobeSort? picked;
    await _pumpLarge(
      tester,
      Padding(
        padding: const EdgeInsets.all(24),
        child: WardrobeFilterBar(
          searchController: search,
          scope: const ItemFilter(),
          readyToWear: false,
          sort: WardrobeSort.statusCleanFirst,
          onQueryChanged: (_) {},
          onScopeChanged: (_) {},
          onReadyToWearChanged: (_) {},
          onSortChanged: (s) => picked = s,
          currentSeason: Season.winter,
          seasonOnly: false,
          onSeasonOnlyChanged: (_) {},
          onOpenDetail: _noop,
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    final label = find.text('상태순');
    // 세 글자(13 × 배율 2)가 줄임표 없이 들어갈 폭.
    expect(tester.getSize(label).width, greaterThan(60));
    await tester.ensureVisible(label);
    await tester.pumpAndSettle();
    await tester.tap(label);
    await tester.pumpAndSettle();
    await tester.tap(find.text('정렬: 최근 착용순'));
    await tester.pumpAndSettle();
    expect(picked, WardrobeSort.recentlyWorn);
  });
}

void _noop() {}
