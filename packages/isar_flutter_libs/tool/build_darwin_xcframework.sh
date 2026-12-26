#!/usr/bin/env bash
set -euo pipefail

# Isar 3 정적 archive를 공개 C API만 노출하는 동적 XCFramework로 감싼다.
# 내부 MDBX/Rust 심볼을 숨겨 Isar Plus와 한 프로세스에서 충돌하지 않게 한다.
# App Store 배포를 위해 iOS 앱에 독립 dylib 대신 서명 가능한 프레임워크로 포함한다.
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
plugin_dir="$(cd "$script_dir/.." && pwd)"
source_xcframework="$plugin_dir/ios/isar_flutter_libs/isar.xcframework"
output_xcframework="$plugin_dir/ios/isar_flutter_libs/isar_legacy.xcframework"

if [[ -e "$output_xcframework" ]]; then
  echo "Output already exists: $output_xcframework" >&2
  echo "Remove only that generated directory before rebuilding." >&2
  exit 1
fi

build_dir="$(mktemp -d "${TMPDIR:-/tmp}/isar_legacy_dynamic.XXXXXX")"
trap 'rm -rf "$build_dir"' EXIT
device_framework="$build_dir/device/IsarLegacy.framework"
simulator_framework="$build_dir/simulator/IsarLegacy.framework"
mkdir -p "$device_framework" "$simulator_framework"

write_framework_info() {
  local framework="$1"
  local platform="$2"
  cat > "$framework/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "https://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleExecutable</key><string>IsarLegacy</string>
  <key>CFBundleIdentifier</key><string>com.closetimo.isar-legacy</string>
  <key>CFBundleName</key><string>IsarLegacy</string>
  <key>CFBundlePackageType</key><string>FMWK</string>
  <key>CFBundleShortVersionString</key><string>3.1.0</string>
  <key>CFBundleVersion</key><string>1</string>
  <key>CFBundleSupportedPlatforms</key><array><string>$platform</string></array>
  <key>MinimumOSVersion</key><string>13.0</string>
</dict>
</plist>
EOF
}

write_framework_info "$device_framework" iPhoneOS
write_framework_info "$simulator_framework" iPhoneSimulator

# 동적 프레임워크는 앱과 별도로 자신의 privacy manifest를 가져야 한다.
for framework in "$device_framework" "$simulator_framework"; do
  cp "$script_dir/IsarLegacy-PrivacyInfo.xcprivacy" "$framework/PrivacyInfo.xcprivacy"
done

device_archive="$source_xcframework/ios-arm64/libisar.a"
simulator_archive="$source_xcframework/ios-arm64_x86_64-simulator/libisar.a"
exports_file="$build_dir/exports.txt"

nm -gU "$device_archive" 2>/dev/null \
  | awk '{print $NF}' \
  | grep '^_isar_' \
  | sort -u > "$exports_file"

xcrun --sdk iphoneos clang \
  -dynamiclib -arch arm64 -miphoneos-version-min=13.0 \
  -Wl,-force_load,"$device_archive" \
  -Wl,-exported_symbols_list,"$exports_file" \
  -Wl,-install_name,@rpath/IsarLegacy.framework/IsarLegacy \
  -o "$device_framework/IsarLegacy" \
  -framework Security

for architecture in arm64 x86_64; do
  xcrun --sdk iphonesimulator clang \
    -dynamiclib -arch "$architecture" -mios-simulator-version-min=13.0 \
    -Wl,-force_load,"$simulator_archive" \
    -Wl,-exported_symbols_list,"$exports_file" \
    -Wl,-install_name,@rpath/IsarLegacy.framework/IsarLegacy \
    -o "$build_dir/libisar_legacy_sim_${architecture}.dylib" \
    -framework Security
done

lipo -create \
  "$build_dir/libisar_legacy_sim_arm64.dylib" \
  "$build_dir/libisar_legacy_sim_x86_64.dylib" \
  -output "$simulator_framework/IsarLegacy"

xcodebuild -create-xcframework \
  -framework "$device_framework" \
  -framework "$simulator_framework" \
  -output "$output_xcframework"
