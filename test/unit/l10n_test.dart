// 007 — 번역 파일의 완전성과 플랫폼 언어 설정이 서로 맞는지 검증한다.

import 'dart:convert';
import 'dart:io';

import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/item_attributes.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../tool/l10n/sync_platform.dart';
import '../support/l10n.dart';

Map<String, String> _messages(File f) => {
  for (final e in (jsonDecode(f.readAsStringSync()) as Map).entries)
    if (!(e.key as String).startsWith('@')) e.key as String: e.value as String,
};

Set<String> _placeholders(String s) => {
  for (final m in RegExp(r'\{(\w+)(?:\}|\s*,\s*plural)').allMatches(s)) m[1]!,
};

void main() {
  final files = {
    for (final f in Directory('lib/l10n').listSync().whereType<File>())
      if (f.path.endsWith('.arb'))
        RegExp(r'app_(\w+)\.arb').firstMatch(f.path)![1]!: f,
  };
  final en = _messages(files['en']!);

  test('지원 언어는 번역 파일 목록과 같고 영어가 기본이다', () {
    expect(AppLocalizations.supportedLocales.first, const Locale('en'));
    expect(
      AppLocalizations.supportedLocales
          .map((l) => l.toLanguageTag().replaceAll('-', '_'))
          .toSet(),
      files.keys.toSet(),
    );
  });

  for (final MapEntry(key: locale, value: file) in files.entries) {
    group(locale, () {
      final messages = _messages(file);

      test('빠지거나 남는 문구가 없다', () {
        expect(messages.keys.toSet(), en.keys.toSet());
        // 한국어 이름 추론 키워드는 카탈로그에 있어 비워 둔다.
        final empty = messages.keys.where(
          (k) =>
              messages[k]!.isEmpty &&
              !(locale == 'ko' && k.startsWith('nameKeywords')),
        );
        expect(empty, isEmpty);
      });

      test('자리표시자가 영어 원문과 같다', () {
        for (final k in en.keys) {
          expect(_placeholders(messages[k]!), _placeholders(en[k]!), reason: k);
        }
      });

      if (locale != 'ko') {
        test('번역되지 않은 한글이 없다', () {
          final left = messages.keys.where(
            (k) => RegExp('[가-힣]').hasMatch(messages[k]!),
          );
          expect(left, isEmpty);
        });
      }
    });
  }

  test('이름 추론 키워드는 카탈로그에 있는 코드만 쓴다', () {
    for (final texts in allAttributeTexts) {
      final k = texts.keywords;
      expect(
        k.subTypes.keys.where((c) => ItemAttributes.subType(c) == null),
        isEmpty,
      );
      expect(
        k.colors.keys.where((c) => ItemAttributes.color(c) == null),
        isEmpty,
      );
      expect(
        k.materials.keys.where((c) => ItemAttributes.material(c) == null),
        isEmpty,
      );
      expect(
        k.patterns.keys.where((c) => ItemAttributes.pattern(c) == null),
        isEmpty,
      );
    }
  });

  test('카탈로그의 모든 코드에 번역 키가 있다(한국어 라벨은 카탈로그와 같다)', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final hangul = RegExp('[가-힣]');
    void check(String ko, String base, String translated) {
      expect(ko, base);
      expect(translated, isNot(matches(hangul)), reason: base);
    }

    for (final d in ItemAttributes.subTypes) {
      check(d.labelOf(koL10n), d.labelKo, d.labelOf(en));
    }
    for (final d in ItemAttributes.colors) {
      check(d.labelOf(koL10n), d.labelKo, d.labelOf(en));
    }
    for (final d in [...ItemAttributes.materials, ...ItemAttributes.patterns]) {
      check(d.labelOf(koL10n), d.labelKo, d.labelOf(en));
    }
    for (final c in Category.values) {
      check(c.labelOf(koL10n), c.labelKo, c.labelOf(en));
    }
    for (final s in Season.values) {
      check(s.labelOf(koL10n), s.labelKo, s.labelOf(en));
    }
    expect(koL10n.untitledItem, untitledItemName);
  });

  test('iOS·Android 언어 설정이 번역 파일과 맞는다', () {
    final pbx = File('ios/Runner.xcodeproj/project.pbxproj').readAsStringSync();
    final android = File(
      'android/app/src/main/res/xml/locales_config.xml',
    ).readAsStringSync();
    expect(
      File('android/app/src/main/AndroidManifest.xml').readAsStringSync(),
      contains('android:localeConfig="@xml/locales_config"'),
    );
    for (final MapEntry(key: locale, value: file) in files.entries) {
      final tag = platformTags[locale] ?? locale;
      final strings = File(
        'ios/Runner/$tag.lproj/InfoPlist.strings',
      ).readAsStringSync();
      final m = _messages(file);
      // 문구를 고친 뒤 tool/l10n/sync_platform.dart를 실행하지 않으면 실패한다.
      expect(strings, contains('"CFBundleDisplayName" = "${m['appName']}";'));
      expect(strings, contains(m['iosCameraUsage']));
      expect(strings, contains(m['iosPhotoLibraryUsage']));
      expect(pbx, contains('$tag.lproj/InfoPlist.strings'), reason: tag);
      expect(android, contains('android:name="$tag"'));
    }
  });
}
