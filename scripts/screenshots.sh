#!/usr/bin/env bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_common.sh"

set -o pipefail

APP_ID="com.sincerelyfaust.aftertone"
TARGET="tool/screenshots/main.dart"
FLOW="$ROOT/tool/screenshots/capture.yaml"
OUTPUT="$ROOT/build/screenshots"
CAPTURE_SHOTS=(home search lyrics library share-studio settings about recent-searches cache backup-restore backup-file)

# Use non-interactive output to prevent terminal progress redraws.
# Preserve command failures through the output pipeline.
run_plain() {
  "$@" 2>&1 | cat
}

usage() {
  cat <<'HELP'
Usage:
  scripts/screenshots.sh [all|android|ios] [all|light|dark] [en_GB|hr_HR|all]

Capture defaults to both platforms, both themes, and English (UK).
Boot dedicated virtual devices first. Set ANDROID_DEVICE and/or IOS_DEVICE
when more than one device of that platform is running. Physical devices are
not supported. Screenshots are saved to build/screenshots/.
HELP
}

case "${1:-}" in
  -h|--help) usage; exit 0 ;;
esac

[[ $# -le 3 ]] || { usage; exit 1; }
case "${1:-all}" in
  all) platforms=(android ios) ;;
  android|ios) platforms=("$1") ;;
  *) usage; exit 1 ;;
esac
case "${2:-all}" in
  all) themes=(light dark) ;;
  light|dark) themes=("$2") ;;
  *) usage; exit 1 ;;
esac
case "${3:-en_GB}" in
  all) languages=(en_GB hr_HR) ;;
  en_GB|hr_HR) languages=("${3:-en_GB}") ;;
  *) usage; exit 1 ;;
esac

require_command fvm
require_command maestro
require_command find
require_command file
require_command cmp
[[ -f "$TARGET" && -f "$FLOW" ]] || die "Screenshot tooling is missing."

# Choose only explicitly identified, booted virtual devices. Do not select or
# erase a physical phone, and do not uninstall an existing app automatically.
android_device=""
ios_device=""
for platform in "${platforms[@]}"; do
  case "$platform" in
    android)
      if ! command -v adb >/dev/null 2>&1; then
        sdk="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}}"
        export PATH="$sdk/platform-tools:$PATH"
      fi
      require_command adb
      devices="$(adb devices | awk '$1 ~ /^emulator-[0-9]+$/ && $2 == "device" {print $1}')"
      android_device="${ANDROID_DEVICE:-$devices}"
      [[ "$android_device" =~ ^emulator-[0-9]+$ ]] ||
        die "Boot one Android emulator or specify ANDROID_DEVICE=emulator-5554."
      printf '%s\n' "$devices" | grep -Fxq "$android_device" || die "Android emulator is not ready."
      ;;
    ios)
      [[ "$(uname -s)" == Darwin ]] || die "iOS capture requires macOS and Xcode."
      require_command xcrun
      devices="$(xcrun simctl list devices booted | sed -nE 's/.*\(([0-9A-Fa-f-]{36})\) \(Booted\).*/\1/p')"
      ios_device="${IOS_DEVICE:-$devices}"
      [[ "$ios_device" =~ ^[0-9A-Fa-f-]{36}$ ]] ||
        die "Boot one iOS simulator or specify IOS_DEVICE with its UUID."
      printf '%s\n' "$devices" | grep -Fxq "$ios_device" || die "iOS simulator is not booted."
      ;;
  esac
done

printf 'Capture installs a debug-only demo app with the normal app ID.\n'
printf 'Use dedicated screenshot emulators/simulators, not a personal development device.\n'
printf 'The script does not clear or uninstall apps. Existing signed installs may prevent installation.\n'

# Temporary capture output is outside build/ so a Flutter build cannot erase it.
work="$(mktemp -d "${TMPDIR:-/tmp}/aftertone-screenshots.XXXXXX")"
active_ios=""
active_android=""
android_demo_allowed=""

android_demo() {
  adb -s "$active_android" shell am broadcast -a com.android.systemui.demo "$@" >/dev/null 2>&1
}

restore_status_bar() {
  if [[ -n "$active_ios" ]]; then
    xcrun simctl status_bar "$active_ios" clear >/dev/null 2>&1 || true
    active_ios=""
  fi
  if [[ -n "$active_android" ]]; then
    android_demo --es command exit || true
    if [[ "$android_demo_allowed" == null || -z "$android_demo_allowed" ]]; then
      adb -s "$active_android" shell settings delete global sysui_demo_allowed >/dev/null 2>&1 || true
    else
      adb -s "$active_android" shell settings put global sysui_demo_allowed "$android_demo_allowed" >/dev/null 2>&1 || true
    fi
    active_android=""
  fi
}

cleanup() {
  restore_status_bar
  rm -rf "$work"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

prepare_status_bar() {
  case "$1" in
    android)
      android_demo_allowed="$(adb -s "$2" shell settings get global sysui_demo_allowed | tr -d '\r')"
      active_android="$2"
      # Demo mode is best-effort: some newer Android images ignore it.
      adb -s "$2" shell settings put global sysui_demo_allowed 1 >/dev/null 2>&1 || true
      android_demo --es command enter || true
      android_demo --es command clock --es hhmm 0941 || true
      android_demo --es command battery --es level 100 --es plugged false || true
      android_demo --es command network --es wifi show --es level 4 --es mobile show --es datatype none || true
      android_demo --es command notifications --es visible false || true
      ;;
    ios)
      active_ios="$2"
      xcrun simctl status_bar "$2" override --time '9:41' --dataNetwork wifi \
        --wifiMode active --wifiBars 3 --cellularMode active --cellularBars 4 \
        --batteryState discharging --batteryLevel 100
      ;;
  esac
}

capture() {
  local platform="$1" theme="$2" language="$3" device output stage raw name image matches previous
  local defines=("--dart-define=AFTERTONE_SCREENSHOT_THEME=$theme" "--dart-define=AFTERTONE_SCREENSHOT_LANGUAGE=$language")

  printf '\n============================================================\n'
  printf 'Capturing %s / %s / %s\n' "$platform" "$theme" "$language"
  printf '============================================================\n'

  case "$platform" in
    android)
      device="$android_device"

      printf '\nBuilding Android application...\n'
      run_plain fvm flutter build apk --debug --target "$TARGET" "${defines[@]}"

      printf '\nInstalling application on %s...\n' "$device"
      run_plain adb -s "$device" install -r "$ROOT/build/app/outputs/flutter-apk/app-debug.apk"
      ;;
    ios)
      device="$ios_device"

      printf '\nBuilding iOS application...\n'
      run_plain fvm flutter build ios --simulator --debug --target "$TARGET" "${defines[@]}"

      printf '\nInstalling application on %s...\n' "$device"
      run_plain xcrun simctl install "$device" "$ROOT/build/ios/iphonesimulator/Runner.app"
      ;;
  esac

  printf '\nPreparing status bar...\n'
  prepare_status_bar "$platform" "$device"

  raw="$work/$platform-$theme-$language-raw"
  stage="$work/$platform-$theme-$language"
  output="$OUTPUT/$platform/$theme/$language"
  mkdir -p "$raw" "$stage" "$output"

  # Remove only the completion marker, not prior screenshots, until a fresh
  # set is available. Preserve Maestro diagnostics even on a failed flow.
  rm -f "$output/.capture-complete"

  printf '\nRunning screenshot capture flow...\n\n'

  if ! run_plain maestro --no-ansi --device="$device" test \
    --test-output-dir="$raw" \
    --debug-output="$raw" \
    "$FLOW"; then
    mkdir -p "$output/diagnostics"
    cp -R "$raw/." "$output/diagnostics/"
    die "Capture failed. See $output/diagnostics."
  fi

  printf '\nRestoring status bar...\n'
  restore_status_bar

  printf '\nValidating captured screenshots...\n'
  for name in "${CAPTURE_SHOTS[@]}"; do
    matches="$(find "$raw" -type f -name "$name.png")"
    [[ -n "$matches" && "$matches" != *$'\n'* ]] || die "Expected exactly one $name.png in $raw."
    image="$matches"
    file -b "$image" | grep -q '^PNG image data' || die "Invalid PNG: $name.png."
    # Different screen subjects must not produce byte-identical captures.
    # Compare against the already validated screenshots before replacing any
    # previous output, and retain the raw images if the flow captured duplicates.
    for previous in "${CAPTURE_SHOTS[@]}"; do
      [[ "$previous" != "$name" ]] || break
      if cmp -s "$image" "$stage/$previous.png"; then
        mkdir -p "$output/diagnostics"
        cp -R "$raw/." "$output/diagnostics/"
        die "Duplicate screenshots: $previous.png and $name.png. See $output/diagnostics."
      fi
    done
    cp "$image" "$stage/$name.png"
    printf '  Validated %s.png\n' "$name"
  done

  printf '\nSaving screenshots...\n'
  for name in "${CAPTURE_SHOTS[@]}"; do
    cp "$stage/$name.png" "$output/$name.png"
  done

  touch "$output/.capture-complete"
  printf '\nSaved %s screenshots to %s\n' "${#CAPTURE_SHOTS[@]}" "$output"
}

printf '\nPreparing Flutter SDK...\n'
run_plain fvm install

printf '\nResolving Flutter dependencies...\n'
run_plain fvm flutter pub get

for platform in "${platforms[@]}"; do
  for theme in "${themes[@]}"; do
    for language in "${languages[@]}"; do
      capture "$platform" "$theme" "$language"
    done
  done
done

printf '\n============================================================\n'
printf 'Capture complete.\n'
printf 'Screenshots saved under %s\n' "$OUTPUT"
printf '============================================================\n'
