// 007 — 자동 이름·이름 추론·검색이 앱 언어로 동작하는지 검증한다.

import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/item_attributes.dart';
import 'package:closetimo/data/models/item_filter.dart';
import 'package:closetimo/features/add_item/sort_items_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/l10n.dart';

AttributeTexts _texts(Locale locale) =>
    LocalizedAttributeTexts(lookupAppLocalizations(locale));

Item _item(String name) => Item(
  name: name,
  category: Category.top,
  washCycle: 5,
  createdAt: DateTime(2026, 12, 1),
  subType: 'knit',
  colors: ['black'],
);

void main() {
  test('자동 이름은 앱 언어로 만든다', () {
    String name(AttributeTexts texts) => autoItemName(
      category: Category.top,
      subType: 'tshirt',
      colors: ['black'],
      texts: texts,
    );
    expect(name(_texts(const Locale('ko'))), '검정 티셔츠');
    expect(name(_texts(const Locale('en'))), 'Black T-shirt');
  });

  test('다른 언어로 만든 자동 이름도 자동 이름으로 알아본다', () {
    for (final texts in allAttributeTexts) {
      final auto = autoItemName(
        category: Category.top,
        subType: 'knit',
        colors: ['black'],
        texts: texts,
      );
      expect(hasAutoName(_item(auto)), isTrue, reason: auto);
      expect(hasAutoName(_item(texts.untitled)), isTrue);
    }
    expect(hasAutoName(_item('My favorite')), isFalse);
  });

  group('이름 추론', () {
    void expectHints(
      Locale locale,
      String name, {
      String? subType,
      List<String> colors = const [],
      String? material,
    }) {
      final h = inferFromName(name, texts: _texts(locale));
      expect(h.subType, subType, reason: name);
      expect(h.colors, colors, reason: name);
      if (material != null) expect(h.material, material, reason: name);
    }

    test('띄어쓰기가 없는 언어', () {
      expectHints(
        const Locale('ja'),
        '黒のニット',
        subType: 'knit',
        colors: ['black'],
      );
      // 한국어 '청바지'처럼 牛仔는 색상(데님) 단서이기도 하다.
      expectHints(
        const Locale('zh'),
        '黑色牛仔裤',
        subType: 'jeans',
        colors: ['black', 'denim'],
      );
    });

    test('합성어는 끝부분으로 찾는다', () {
      expectHints(
        const Locale('de'),
        'Schwarze Lederjacke',
        subType: 'jacket',
        colors: ['black'],
      );
    });

    test('중심 명사가 앞에 오는 언어는 앞의 단어를 쓴다', () {
      expectHints(
        const Locale('es'),
        'Camiseta negra',
        subType: 'tshirt',
        colors: ['black'],
      );
      expectHints(
        const Locale('fr'),
        'Robe noire',
        subType: 'dress',
        colors: ['black'],
      );
    });

    test('철자가 같으면 앱 언어의 뜻을 따른다', () {
      expectHints(
        const Locale('nl'),
        'Zwart vest',
        subType: 'cardigan',
        colors: ['black'],
      );
      expectHints(
        const Locale('nb'),
        'Grå dress',
        subType: 'blazer',
        colors: ['gray'],
      );
      expectHints(
        const Locale('en'),
        'White polo shirt',
        subType: 'polo',
        colors: ['white'],
      );
      expectHints(const Locale('en'), 'Vest', subType: 'vest');
      expectHints(const Locale('en'), 'Wool jumper', subType: 'knit');
    });

    test('다른 단어 속 글자는 찾지 않는다', () {
      // tie(넥타이)가 'necktie'가 아닌 'tier' 같은 단어에서 잡히면 안 된다.
      expectHints(const Locale('en'), 'Tiered top');
    });

    test('한국어 규칙은 그대로다', () {
      expectHints(
        const Locale('ko'),
        '검정 니트 조끼',
        subType: 'vest',
        colors: ['black'],
        material: null,
      );
    });
  });

  test('튀르키예어 대문자 İ·I도 찾는다', () {
    final tr = _texts(const Locale('tr'));
    expect(inferFromName('KIRMIZI TİŞÖRT', texts: tr).colors, ['red']);
    expect(inferFromName('KIRMIZI TİŞÖRT', texts: tr).subType, 'tshirt');
    final red = _item('N1')..colors = ['red'];
    expect(ItemFilter(query: 'KIRMIZI', texts: tr).matches(red), isTrue);
    expect(ItemFilter(query: 'kırmızı', texts: tr).matches(red), isTrue);
    expect(inferFromName('İpek gömlek', texts: tr).material, 'silk');
    final silk = _item('N1')..material = 'silk';
    expect(ItemFilter(query: 'ipek', texts: tr).matches(silk), isTrue);
    expect(ItemFilter(query: 'İPEK', texts: tr).matches(silk), isTrue);
  });

  test('각 언어의 라벨을 이름에 쓰면 같은 값을 찾는다', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final texts = _texts(locale);
      for (final d in ItemAttributes.subTypes) {
        final name = texts.subType(d);
        expect(
          inferFromName(name, texts: texts).subType,
          d.code,
          reason: '$locale: $name',
        );
      }
      for (final d in ItemAttributes.colors) {
        final name = texts.color(d);
        expect(
          inferFromName(name, texts: texts).colors.first,
          d.code,
          reason: '$locale: $name',
        );
      }
    }
  });

  test('검색은 화면에 보이는 언어의 속성 라벨로 찾는다', () {
    final item = _item('N1');
    final en = _texts(const Locale('en'));
    expect(ItemFilter(query: 'black', texts: en).matches(item), isTrue);
    expect(ItemFilter(query: 'KNIT', texts: en).matches(item), isTrue);
    expect(ItemFilter(query: 'white', texts: en).matches(item), isFalse);
    expect(const ItemFilter(query: '검정').matches(item), isTrue);
  });
}
