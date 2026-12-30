// 007 — ARB 문구를 플랫폼 파일로 옮긴다.
//
//   dart run tool/l10n/sync_platform.dart
//
// - ios/Runner/<언어>.lproj/InfoPlist.strings: 앱 이름, 카메라·사진 권한 안내
// - android/app/src/main/res/xml/locales_config.xml: Android 13+ 앱별 언어 목록
//
// 언어를 추가하면 Xcode 프로젝트(project.pbxproj)의 knownRegions와 InfoPlist.strings
// 묶음에도 등록한다(가드: test/unit/l10n_test.dart).

import 'dart:convert';
import 'dart:io';

/// ARB 언어 이름 → 플랫폼 언어 태그. 적지 않은 언어는 이름이 같다.
const platformTags = {'zh': 'zh-Hans', 'zh_Hant': 'zh-Hant'};

void main() {
  final arbs =
      Directory('lib/l10n')
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.arb'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  final tags = <String>[];
  for (final file in arbs) {
    final arb = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final locale = arb['@@locale'] as String;
    final tag = platformTags[locale] ?? locale;
    tags.add(tag);
    String text(String key) =>
        (arb[key] as String).replaceAll(r'\', r'\\').replaceAll('"', r'\"');
    File('ios/Runner/$tag.lproj/InfoPlist.strings')
      ..createSync(recursive: true)
      ..writeAsStringSync('''
/* tool/l10n/sync_platform.dart가 만든다. 문구는 lib/l10n/app_$locale.arb에서 고친다. */
"CFBundleDisplayName" = "${text('appName')}";
"CFBundleName" = "${text('appName')}";
"NSCameraUsageDescription" = "${text('iosCameraUsage')}";
"NSPhotoLibraryUsageDescription" = "${text('iosPhotoLibraryUsage')}";
''');
  }
  File('android/app/src/main/res/xml/locales_config.xml')
    ..createSync(recursive: true)
    ..writeAsStringSync('''
<?xml version="1.0" encoding="utf-8"?>
<!-- tool/l10n/sync_platform.dart가 만든다. -->
<locale-config xmlns:android="http://schemas.android.com/apk/res/android">
${tags.map((t) => '    <locale android:name="$t" />').join('\n')}
</locale-config>
''');
  stdout.writeln('Synced ${tags.length} locales: ${tags.join(', ')}');
}
