// 출시 설정(앱 ID·release 서명)이 결정 사항과 어긋나지 않는지 파일 단위로 검증한다.
// (#25 앱 ID 확정, QA F-01 / #11 release 빌드가 debug 키로 서명되던 결함 회귀 방지)

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

String _read(String path) => File(path).readAsStringSync();

const _appId = 'com.closetimo.app';

void main() {
  final gradle = _read('android/app/build.gradle.kts');

  test('Android namespace·applicationId는 확정된 앱 ID다', () {
    expect(gradle, contains('namespace = "$_appId"'));
    expect(gradle, contains('applicationId = "$_appId"'));
    expect(gradle, isNot(contains('TODO')));

    const activity =
        'android/app/src/main/kotlin/com/closetimo/app/MainActivity.kt';
    expect(_read(activity), startsWith('package $_appId\n'));
  });

  test('설정 화면의 앱 정보는 pubspec 버전과 같다', () {
    final version = RegExp(
      r'^version: ([\d.]+)\+\d+$',
      multiLine: true,
    ).firstMatch(_read('pubspec.yaml'))!.group(1);
    expect(
      _read('lib/features/settings/settings_screen.dart'),
      matches(
        RegExp(
          "label: context\\.l10n\\.appInfo,\\s*textValue: 'v${RegExp.escape(version!)}'",
        ),
      ),
    );
  });

  test('iOS 번들 ID는 Android 앱 ID와 같다', () {
    final ids = RegExp(r'PRODUCT_BUNDLE_IDENTIFIER = ([^;]+);')
        .allMatches(_read('ios/Runner.xcodeproj/project.pbxproj'))
        .map((m) => m.group(1))
        .toSet();
    expect(ids, {_appId, '$_appId.RunnerTests'});
  });

  test('iOS의 Debug·Profile·Release 빌드는 iPhone만 지원한다', () {
    final families = RegExp(r'TARGETED_DEVICE_FAMILY = ([^;]+);')
        .allMatches(_read('ios/Runner.xcodeproj/project.pbxproj'))
        .map((match) => match.group(1));
    expect(families, ['1', '1', '1']);
  });

  test('iOS 배포 빌드는 Dart FFI가 찾는 외부 심볼을 유지한다', () {
    final config = _read('ios/Flutter/Release.xcconfig');
    expect(config, contains('STRIP_STYLE = non-global'));
  });

  test('iOS 앱은 자체 암호화가 없다고 신고해 업로드마다 수출 규정을 묻지 않는다', () {
    expect(
      _read('ios/Runner/Info.plist'),
      contains(RegExp(r'<key>ITSAppUsesNonExemptEncryption</key>\s*<false/>')),
    );
  });

  test('iOS 앱과 legacy 프레임워크는 Isar가 쓰는 API의 사유를 신고한다', () {
    // 신고가 없으면 App Store Connect가 업로드를 거부한다.
    for (final path in [
      'ios/Runner/PrivacyInfo.xcprivacy',
      'packages/isar_flutter_libs/tool/IsarLegacy-PrivacyInfo.xcprivacy',
    ]) {
      final manifest = _read(path);
      for (final (category, reason) in [
        ('FileTimestamp', 'C617.1'),
        ('DiskSpace', 'E174.1'),
        ('SystemBootTime', '35F9.1'),
      ]) {
        expect(
          manifest,
          matches(
            RegExp(
              '<string>NSPrivacyAccessedAPICategory$category</string>'
              r'\s*<key>NSPrivacyAccessedAPITypeReasons</key>\s*<array>'
              '\\s*<string>${RegExp.escape(reason)}</string>',
            ),
          ),
          reason: '$path $category',
        );
      }
    }
    expect(
      _read('ios/Runner.xcodeproj/project.pbxproj'),
      contains('PrivacyInfo.xcprivacy in Resources */,'),
    );
  });

  test('release 서명은 key.properties의 업로드 키를 쓴다', () {
    expect(gradle, contains('rootProject.file("key.properties")'));
    expect(gradle, contains('create("release")'));
    expect(
      gradle,
      contains('if (hasUploadKey) signingConfigs.getByName("release")'),
    );
    // 업로드 키가 없으면 스토어용 AAB 빌드는 실패해야 한다.
    expect(gradle, contains('it.name.contains("bundle", ignoreCase = true)'));
    expect(gradle, contains('Release app bundle requires an upload key.'));
  });

  test('서명 비밀 파일은 저장소에서 무시된다', () {
    final ignore = _read('android/.gitignore');
    expect(ignore, contains('key.properties'));
    expect(ignore, contains('**/*.jks'));
    expect(File('android/key.properties.example').existsSync(), isTrue);
  });
}
