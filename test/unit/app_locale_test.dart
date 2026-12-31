// 007 — 기기 언어에서 앱 언어를 고르는 규칙.

import 'package:closetimo/app/app_locale.dart';
import 'package:closetimo/l10n/l10n.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

Locale _resolve(List<Locale>? preferred) =>
    resolveAppLocale(preferred, AppLocalizations.supportedLocales);

const _hant = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');

void main() {
  test('지역이 달라도 같은 언어를 쓴다', () {
    expect(_resolve([const Locale('ko', 'KR')]), const Locale('ko'));
    expect(_resolve([const Locale('es', 'MX')]), const Locale('es'));
    expect(_resolve([const Locale('pt', 'PT')]), const Locale('pt'));
  });

  test('지원하지 않는 언어는 다음 선호 언어, 없으면 영어', () {
    expect(
      _resolve([const Locale('th'), const Locale('ja', 'JP')]),
      const Locale('ja'),
    );
    expect(_resolve([const Locale('th')]), const Locale('en'));
    expect(_resolve(null), const Locale('en'));
  });

  test('중국어는 문자와 지역으로 간체·번체를 나눈다', () {
    expect(_resolve([const Locale('zh', 'CN')]), const Locale('zh'));
    for (final region in ['TW', 'HK', 'MO']) {
      expect(_resolve([Locale('zh', region)]), _hant, reason: region);
    }
    expect(
      _resolve([
        const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hant',
          countryCode: 'HK',
        ),
      ]),
      _hant,
    );
    expect(
      _resolve([
        const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
          countryCode: 'HK',
        ),
      ]),
      const Locale('zh'),
    );
  });

  test('노르웨이어 코드 no·nn은 보크몰로 본다', () {
    expect(_resolve([const Locale('no', 'NO')]), const Locale('nb'));
    expect(_resolve([const Locale('nn', 'NO')]), const Locale('nb'));
  });
}
