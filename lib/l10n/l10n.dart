// 007 — 화면 문구 접근점. 위젯에서는 `context.l10n.키`로 쓴다.
//
// 문구 원본은 이 폴더의 app_*.arb이고 `flutter gen-l10n`이 AppLocalizations를 만든다.
// 이 파일은 데이터 모델을 모른다(core에서도 쓴다). 모델 라벨은 item_labels.dart를 쓴다.

import 'package:flutter/widgets.dart';

import '../generated/l10n/app_localizations.dart';

export '../generated/l10n/app_localizations.dart';

/// 기준 언어(한국어). 지역화 delegate가 없는 위젯 트리에서만 쓴다.
const Locale baseLocale = Locale('ko');

extension AppLocalizationsContext on BuildContext {
  /// 현재 앱 언어의 문구.
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ??
      lookupAppLocalizations(baseLocale);
}
