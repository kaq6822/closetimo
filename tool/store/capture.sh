#!/usr/bin/env bash
# 스토어 화면 원본 촬영. 앱 데이터를 지우므로 시뮬레이터·에뮬레이터에서만 실행한다.
# 사용법: tool/store/capture.sh ios|android <device-id>
set -euo pipefail
cd "$(dirname "$0")/../.."
platform=$1; device=$2; app=com.closetimo.app
adb="${ADB:-adb}"
out="build/store/raw/$platform"; mkdir -p "$out"
garments="$PWD/tool/store/garments"
if [[ $platform == ios ]]; then
  xcrun simctl list devices booted | grep -q "$device" || { echo "Simulator not booted: $device" >&2; exit 1; }
  xcrun simctl status_bar "$device" override --time 9:41 --batteryState charged --batteryLevel 100 --wifiBars 3 --cellularBars 4
else
  [[ $device == emulator-* ]] || { echo "Emulator only: $device" >&2; exit 1; }
  remote=/data/local/tmp/closetimo_garments
  "$adb" -s "$device" shell rm -rf "$remote"
  "$adb" -s "$device" push "$garments" "$remote" >/dev/null
  "$adb" -s "$device" shell chmod -R a+rX "$remote"
  garments=$remote
  demo() { "$adb" -s "$device" shell am broadcast -a com.android.systemui.demo -e command "$@" >/dev/null; }
  "$adb" -s "$device" shell settings put global sysui_demo_allowed 1
  demo enter; demo clock -e hhmm 0941; demo battery -e level 100 -e plugged false
  demo network -e wifi show -e level 4; demo notifications -e visible false
  trap 'demo exit; "$adb" -s "$device" shell settings delete global sysui_demo_allowed >/dev/null' EXIT
fi
reset_app() {
  if [[ $platform == ios ]]; then xcrun simctl uninstall "$device" $app || true
  else "$adb" -s "$device" uninstall $app >/dev/null 2>&1 || true; fi
}
drive() {
  SHOTS_DIR=$out flutter drive --driver=test_driver/integration_test.dart \
    --target=integration_test/store_capture.dart -d "$device" \
    --dart-define=STORE_GARMENTS="$garments" --dart-define=STORE_MODE="$1"
}
reset_app; drive shots >"$out/shots.log" 2>&1
reset_app; drive video >"$out/video.log" 2>&1 & pid=$!
until grep -q 'STORE_MARK ready' "$out/video.log" 2>/dev/null; do
  kill -0 $pid 2>/dev/null || { tail -20 "$out/video.log" >&2; exit 1; }
  sleep 0.2
done
if [[ $platform == ios ]]; then
  xcrun simctl io "$device" recordVideo --codec h264 --force "$out/raw.mov" 2>"$out/rec.log" & rec=$!
else
  "$adb" -s "$device" shell screenrecord --bit-rate 20000000 --time-limit 60 /data/local/tmp/store.mp4 & rec=$!
fi
until grep -q 'STORE_MARK end' "$out/video.log"; do kill -0 $pid 2>/dev/null || break; sleep 0.2; done
if [[ $platform == ios ]]; then kill -INT $rec; else "$adb" -s "$device" shell pkill -INT screenrecord; fi
wait $rec || true; wait $pid
if [[ $platform == android ]]; then
  sleep 1; "$adb" -s "$device" pull /data/local/tmp/store.mp4 "$out/raw.mp4" >/dev/null
  "$adb" -s "$device" shell rm -f /data/local/tmp/store.mp4
fi
grep -o 'STORE_MARK.*' "$out/video.log"
