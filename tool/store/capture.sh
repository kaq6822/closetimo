#!/usr/bin/env bash
# 스토어 화면 원본 촬영. 앱 데이터를 지우므로 시뮬레이터·에뮬레이터에서만 실행한다.
# 사용법: tool/store/capture.sh ios|android <device-id>
set -euo pipefail
cd "$(dirname "$0")/../.."
platform=$1; device=$2; app=com.closetimo.app
adb="${ADB:-adb}"
out="build/store/raw/$platform"; mkdir -p "$out"
garments="$PWD/tool/store/garments"
# flutter는 하위 프로세스로 돌므로 함께 끝낸다.
kill_tree() {
  local child
  for child in $(pgrep -P "$1" || true); do kill_tree "$child"; done
  kill "$1" 2>/dev/null || true
}
# 중간에 실패해도 남은 작업을 끝내고 기기 상태바를 되돌린다.
cleanup() {
  for job in $(pgrep -P $$ || true); do kill_tree "$job"; done
  if [[ $platform == ios ]]; then xcrun simctl status_bar "$device" clear || true
  else
    demo exit || true
    "$adb" -s "$device" shell settings delete global sysui_demo_allowed >/dev/null || true
  fi
}
if [[ $platform == ios ]]; then
  # 이름이나 일부만 받으면 flutter가 연결된 실제 iPhone을 고를 수 있어 UDID 전체가 같을 때만 실행한다.
  xcrun simctl list devices booted | grep -oE '[0-9A-F]{8}(-[0-9A-F]{4}){3}-[0-9A-F]{12}' | grep -Fxq -- "$device" || { echo "Not a booted simulator UDID: $device" >&2; exit 1; }
  trap cleanup EXIT
  xcrun simctl status_bar "$device" override --time 9:41 --batteryState charged --batteryLevel 100 --wifiBars 3 --cellularBars 4
else
  [[ $device =~ ^emulator-[0-9]+$ ]] || { echo "Emulator only: $device" >&2; exit 1; }
  remote=/data/local/tmp/closetimo_garments
  "$adb" -s "$device" shell rm -rf "$remote"
  "$adb" -s "$device" push "$garments" "$remote" >/dev/null
  "$adb" -s "$device" shell chmod -R a+rX "$remote"
  garments=$remote
  demo() { "$adb" -s "$device" shell am broadcast -a com.android.systemui.demo -e command "$@" >/dev/null; }
  trap cleanup EXIT
  "$adb" -s "$device" shell settings put global sysui_demo_allowed 1
  demo enter; demo clock -e hhmm 0941; demo battery -e level 100 -e plugged false
  demo network -e wifi show -e level 4; demo notifications -e visible false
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
fail() { tail -20 "$1" >&2; echo "Capture failed, see $1" >&2; exit 1; }
reset_app; drive shots >"$out/shots.log" 2>&1 || fail "$out/shots.log"
# 이전 실행의 로그·녹화를 이번 것으로 착각하지 않도록 먼저 지운다.
rm -f "$out/video.log" "$out"/raw.m*
reset_app; drive video >"$out/video.log" 2>&1 & pid=$!
until grep -q 'STORE_MARK ready' "$out/video.log" 2>/dev/null; do
  kill -0 $pid 2>/dev/null || fail "$out/video.log"
  sleep 0.2
done
if [[ $platform == ios ]]; then
  xcrun simctl io "$device" recordVideo --codec h264 --force "$out/raw.mov" 2>"$out/rec.log" & rec=$!
else
  "$adb" -s "$device" shell screenrecord --bit-rate 20000000 --time-limit 60 /data/local/tmp/store.mp4 & rec=$!
fi
until grep -q 'STORE_MARK end' "$out/video.log"; do kill -0 $pid 2>/dev/null || break; sleep 0.2; done
if [[ $platform == ios ]]; then kill -INT $rec || true; else "$adb" -s "$device" shell pkill -INT screenrecord || true; fi
wait $rec || true
wait $pid || fail "$out/video.log"
if [[ $platform == android ]]; then
  sleep 1; "$adb" -s "$device" pull /data/local/tmp/store.mp4 "$out/raw.mp4" >/dev/null
  "$adb" -s "$device" shell rm -f /data/local/tmp/store.mp4
fi
ls "$out"/raw.m* >/dev/null || { echo 'Screen recording is missing' >&2; exit 1; }
grep -o 'STORE_MARK.*' "$out/video.log"
