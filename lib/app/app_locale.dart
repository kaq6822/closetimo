// 007 — 기기 언어 목록에서 앱 언어를 고른다.

import 'package:flutter/widgets.dart';

/// 기기 언어([preferred])에 맞는 지원 언어. 없으면 목록의 첫 언어(영어)를 쓴다.
///
/// Flutter 기본 규칙에 두 가지를 더한다.
/// - 문자 정보 없이 오는 `zh-TW`·`zh-HK`·`zh-MO`는 번체로 본다.
/// - 노르웨이어의 옛 코드 `no`와 뉘노르스크 `nn`은 보크몰(`nb`)로 보여 준다.
Locale resolveAppLocale(List<Locale>? preferred, Iterable<Locale> supported) =>
    basicLocaleListResolution(preferred?.map(_normalize).toList(), supported);

Locale _normalize(Locale locale) {
  if (locale.languageCode == 'zh' &&
      locale.scriptCode == null &&
      const {'TW', 'HK', 'MO'}.contains(locale.countryCode)) {
    return Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hant',
      countryCode: locale.countryCode,
    );
  }
  if (locale.languageCode == 'no' || locale.languageCode == 'nn') {
    return Locale('nb', locale.countryCode);
  }
  return locale;
}
