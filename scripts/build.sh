#!/usr/bin/env bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_common.sh"

[[ $# -eq 0 ]] || die "Usage: scripts/build.sh"
[[ "$(uname -s)" == Darwin ]] || die "Building both platforms requires macOS and Xcode."
for tool in git fvm xcodebuild ditto unzip shasum; do
  require_command "$tool"
done
require_clean_tree
read_version

[[ -f android/key.properties ]] || die "Missing android/key.properties. See BUILD.md."
git check-ignore -q android/key.properties ||
  die "android/key.properties must be ignored and untracked."
for property in storePassword keyPassword keyAlias storeFile; do
  grep -Eq "^[[:space:]]*$property[[:space:]]*=[[:space:]]*[^[:space:]]" android/key.properties ||
    die "Missing $property in android/key.properties."
done

# Locate the Android SDK's signature verifier. An explicit path takes precedence.
APKSIGNER="${APKSIGNER:-}"
if [[ -z "$APKSIGNER" ]]; then
  APKSIGNER="$(command -v apksigner || true)"
fi
if [[ -z "$APKSIGNER" ]]; then
  sdk="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}}"
  for candidate in "$sdk"/build-tools/*/apksigner; do
    if [[ -x "$candidate" ]]; then APKSIGNER="$candidate"; fi
  done
fi
[[ -x "$APKSIGNER" ]] || die "Install Android SDK Build-Tools or set APKSIGNER to its executable path."

printf 'Building Aftertone %s (%s) from %s\n' "$VERSION" "$BUILD_NUMBER" "$COMMIT"

fvm install
fvm flutter clean
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm dart run slang analyze
fvm flutter analyze
require_build_checkout

# Build both platforms before staging release assets.
fvm flutter build apk --release
fvm flutter build ios --release --no-codesign
require_build_checkout

apk="$ROOT/build/app/outputs/flutter-apk/app-release.apk"
app="$ROOT/build/ios/iphoneos/Runner.app"
[[ -s "$apk" ]] || die "APK not found."
[[ -d "$app" ]] || die "iOS application bundle not found."

certificate="$("$APKSIGNER" verify --verbose --print-certs "$apk")"
printf '%s\n' "$certificate"
if printf '%s\n' "$certificate" | grep -qi 'CN=Android Debug'; then
  die "Refusing to distribute a debug-signed APK."
fi

plist="$app/Info.plist"
[[ "$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$plist")" == "$VERSION" ]] ||
  die "Unexpected iOS version."
[[ "$(/usr/libexec/PlistBuddy -c 'Print CFBundleVersion' "$plist")" == "$BUILD_NUMBER" ]] ||
  die "Unexpected iOS build number."
[[ "$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$plist")" == com.sincerelyfaust.aftertone ]] ||
  die "Unexpected iOS bundle identifier."

# Build in a temporary directory, then move the verified assets into place.
mkdir -p "$ROOT/build"
stage="$(mktemp -d "$ROOT/build/.release.XXXXXX")"
trap 'rm -rf "$stage"' EXIT

cp "$apk" "$stage/Aftertone.apk"
mkdir -p "$stage/Payload"
ditto "$app" "$stage/Payload/Runner.app"
ditto -c -k --norsrc --keepParent "$stage/Payload" "$stage/Aftertone.ipa"
rm -rf "$stage/Payload"
unzip -tq "$stage/Aftertone.ipa"
(
  cd "$stage"
  shasum -a 256 Aftertone.apk Aftertone.ipa > SHA256SUMS.txt
  shasum -a 256 -c SHA256SUMS.txt
)
build_info > "$stage/build-info.txt"

rm -rf "$RELEASE_DIR"
mv "$stage" "$RELEASE_DIR"
printf 'Release assets: %s\n' "$RELEASE_DIR"
