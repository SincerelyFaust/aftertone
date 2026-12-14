# Building and releasing Aftertone

Aftertone releases contain a signed Android APK and an unsigned iOS IPA for sideloading. Both are built locally on macOS, using the Flutter version in `.fvmrc`. Releases are published to GitHub, not the app stores.

## Prerequisites

- [FVM](https://fvm.app/) and a configured [Flutter development environment](https://docs.flutter.dev/get-started/install).
- Android SDK, SDK Build-Tools (including `apksigner`), and a compatible JDK with `keytool`. Install the Android SDK platform required by `android/app/build.gradle.kts` (currently at least API 37).
- Xcode with iOS development support and accepted licence agreements. Configure any additional tooling reported by `flutter doctor`.
- Git and [GitHub CLI](https://cli.github.com/) with write access to `sincerelyfaust/aftertone`.

```bash
brew install gh
gh auth login --hostname github.com
gh auth setup-git

fvm install
fvm flutter doctor -v
```

Resolve relevant Android and iOS tooling issues before building. Project tooling lives in `tool/` and uses the Dart SDK bundled with the Flutter version in `.fvmrc`. Run commands through `fvm dart run` from the repository root. The tools do not install system tools or change your signing settings.

The original six shell scripts are temporarily retained under `scripts/` as a fallback until the Dart replacements have been validated on macOS, including interrupted captures and the release build. Do not mix the two implementations during the same operation. Remove the legacy directory in a separate commit after verification.

### Validate project tooling

Format and analyze the Dart tooling before committing changes.

```bash
fvm dart format tool
fvm flutter analyze
```

CI runs Flutter static analysis and translation checks using its pinned Flutter SDK. Verify tooling changes locally without publishing a release. The screenshot tool streams non-interactive output; if FVM needs interactive setup, run `fvm install` first. The tool handles SIGINT and SIGTERM, stops the active child command and runs cleanup, including status-bar restoration. Forced termination (`SIGKILL`), power loss or a disconnected simulator cannot guarantee cleanup; clear iOS overrides with `xcrun simctl status_bar <uuid> clear` if necessary.

## Android signing (one-time setup)

**If you already have Aftertone's release keystore, reuse it. Do not create a replacement.** Android updates require a compatible signing certificate.

If this is your first signed release, create a key outside the repository:

```bash
mkdir -p "$HOME/.keystores"

keytool -genkeypair -v \
  -keystore "$HOME/.keystores/aftertone-release.jks" \
  -storetype JKS \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000 \
  -alias aftertone
```

The store password protects the keystore and the key password protects the signing key. They can be the same (press Enter at the key-password prompt to reuse the store password).

Create `android/key.properties` locally with your actual values:

```properties
storePassword=YOUR_KEYSTORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=aftertone
storeFile=/absolute/path/to/aftertone-release.jks
```

Use an absolute path, not `~` or `$HOME`. Java properties files do not expand shell variables. Escape special characters as required by Java properties syntax.

```bash
chmod 600 android/key.properties
chmod 600 "$HOME/.keystores/aftertone-release.jks"
git check-ignore android/key.properties
```

The Gradle release configuration already reads this file. Never commit the keystore, passwords or `key.properties`. Keep secure backups of the original key and both passwords. The build script refuses to proceed without the local signing configuration and verifies the APK signature; compare the printed certificate fingerprint with your existing release key before publishing.

If `apksigner` is not on `PATH`, the script searches `$ANDROID_HOME`, `$ANDROID_SDK_ROOT`, or the default macOS SDK directory. To override:

```bash
export APKSIGNER="$HOME/Library/Android/sdk/build-tools/<version>/apksigner"
```

Replace `<version>` with an installed Build-Tools version.

## iOS signing

The IPA is intentionally unsigned. No paid Apple Developer membership or distribution certificate is needed to create it. The recipient signs it using a sideloading tool such as [SideStore](https://sidestore.io/). Set up SideStore separately using its official instructions; free Apple Accounts generally require app refreshes every seven days.

The IPA is not an App Store distribution build and cannot be installed by tapping the file alone.

## Prepare a release

1. Set the intended version and increment the build number in `pubspec.yaml` (for example `1.0.1+2` after `1.0.0+1`).
2. Regenerate affected models and translations, run the usual checks, and commit all changes. The working tree must be clean.
3. For publishing, switch to `main` and make sure `origin` points to the official repository. Review the intended release version, distribution permissions and release notes. Do not reuse a published version.

The scripts derive the version, tag (`v<version>`) and source commit automatically. They do not bump versions or commit source changes for you.

## Extract release context

To prepare release notes or review changes since the previous release, commit all intended changes and run:

```bash
fvm dart run tool/release_context.dart
```

The script uses the nearest reachable version tag by default and requires a stable release tag. To select a specific previous release or change the output directory:

```bash
fvm dart run tool/release_context.dart v1.0.0
fvm dart run tool/release_context.dart v1.0.0 "$HOME/Desktop"
```

It requires Git, `zip` and a clean working tree. The base tag must be an ancestor of `HEAD` and point to an earlier commit. If `HEAD` is already tagged, specify an earlier release tag explicitly.

The default output is `$HOME/Downloads/aftertone-release-context-<base-tag>-<commit>.zip`, containing:

```text
aftertone-commits.txt
aftertone-changes.txt
aftertone-diff.patch
aftertone-<base-tag>.zip
aftertone-next.zip
```

The archive contains the commit history, diff statistics, full diff (including binary changes), and source snapshots of the previous release and current commit. It uses committed Git content only, so untracked signing credentials and local files are excluded. Review the archive before sharing it, since any sensitive content already committed to Git can still be included.

This is an optional, local-only step. It does not build the app, change versions, create tags, push commits or publish a release. Existing context archives are not overwritten.

## Capture screenshots

Screenshot generation is optional and independent of release deployment. It uses [Maestro](https://docs.maestro.dev/) locally to navigate the actual Flutter screens and save PNGs. The capture flow is for promotional assets, not an automated test suite.

Install the Maestro CLI (Java 17+ and a configured `JAVA_HOME` are required):

```bash
brew install mobile-dev-inc/tap/maestro
maestro --help
```

Boot a **dedicated** Android emulator in Android Studio and/or an iOS simulator in Xcode. Use the same device model, display settings and time zone for consistent screenshots across releases. The README screenshots use a 1206 × 2622 iPhone display; use a simulator with matching dimensions for consistent promotional assets. Physical devices are not supported.

The script installs a debug-only build using the normal Aftertone application ID. It does not erase the existing app or uninstall it, but it does replace the installed binary on the selected virtual device. Use devices reserved for screenshots; if installation fails due to a conflicting signing certificate, use a fresh dedicated virtual device. Restore the ordinary development build with `fvm flutter run` when finished if needed.

With the intended source and generated files up to date, capture both platforms, both themes and English (UK):

```bash
fvm dart run tool/screenshots.dart
```

To capture only the existing README's dark iOS style, or other combinations:

```bash
fvm dart run tool/screenshots.dart ios dark
fvm dart run tool/screenshots.dart android light
fvm dart run tool/screenshots.dart ios all all
fvm dart run tool/screenshots.dart ios dark hr_HR
```

The positional arguments are platform (`all`, `android`, `ios`), theme (`all`, `light`, `dark`) and language (`en_GB`, `hr_HR`, `all`). The defaults are `all all en_GB`. Boot only one device of each requested platform, or specify the target explicitly:

```bash
adb devices
xcrun simctl list devices booted
ANDROID_DEVICE=emulator-5554 fvm dart run tool/screenshots.dart android dark
IOS_DEVICE="<simulator-uuid>" fvm dart run tool/screenshots.dart ios dark
```

Replace `<simulator-uuid>` with the booted simulator's actual UUID. If `adb` is not on `PATH`, the script searches the configured Android SDK or default macOS SDK directory.

The capture entry point (`tool/screenshots/main.dart`) uses the production app, real Drift repositories and a curated selection of real songs retrieved from LRCLIB at startup. It seeds an isolated in-memory SQLite database and preferences store with history, favourite songs, saved excerpts and cache entries on each launch. An internet connection is required to retrieve the initial song data and lyrics; subsequent fixture requests are served from memory. The update service and example backup file are supplied locally. No demo data is bundled by the normal release entry point.

The script captures eleven screenshot subjects, covering the main app flows and data management screens. iOS status-bar overrides are applied automatically; Android status-bar demo mode is best-effort, depending on the emulator's system image. The tool attempts to clear its status-bar overrides on normal exit, failure, SIGINT and SIGTERM. It restores the prior Android demo-mode permission and reports failed restoration. Each successful combination produces eleven full-resolution PNGs in the ignored directory:

```text
build/screenshots/ios/dark/en_GB/
├── home.png
├── recent-searches.png
├── search.png
├── lyrics.png
├── library.png
├── share-studio.png
├── settings.png
├── cache.png
├── backup-restore.png
├── backup-file.png
└── about.png
```

A complete capture does not overwrite existing documentation assets. If a flow fails or a capture is invalid, its Maestro diagnostics are retained in the output directory. Earlier captures are retained without a completion marker until a complete replacement set is available. UI changes can require updating selectors in `tool/screenshots/capture.yaml`; use `maestro studio` or `maestro hierarchy` to inspect the running demo app. The capture waits for screen-specific content before taking a screenshot, and the script rejects byte-identical captures of different screen subjects before replacing the output set. Visually inspect the resulting images before publishing them; these checks do not guarantee that every capture is correct.

Generated screenshots can be copied into the documentation or website manually as needed. Optimise the PNGs losslessly for `docs/screenshots/` and use lossless WebP for the website’s `public/images/screenshots/` directory. Preserve the original dimensions, verify the exported images and update website image dimensions if the capture resolution changes. Screenshot builds do not need release signing and do not call `tool/deploy.dart`.

**Preserve any screenshots you want to keep before running `tool/build.dart` or `tool/deploy.dart`.** The release build runs `fvm flutter clean`, which removes `build/screenshots/`. Copy the screenshots outside the build directory first, for example:

```bash
cp -R build/screenshots "$HOME/Downloads/aftertone-screenshots"
```

## Build

From the repository root:

```bash
fvm dart run tool/build.dart
```

The script performs dependency installation, code generation, translation checks and Flutter analysis, then builds both platforms. If any tracked or unignored files change during generation or building, it stops so you can review and commit them before rebuilding.

The underlying release commands are:

```bash
fvm flutter build apk --release
fvm flutter build ios --release --no-codesign
```

The APK comes from `build/app/outputs/flutter-apk/app-release.apk`. The script packages `build/ios/iphoneos/Runner.app` in a `Payload/` directory to create the IPA, checks the iOS bundle version and identifier, verifies the Android signature, tests the IPA archive and generates SHA-256 checksums.

Outputs:

```text
build/release/
├── Aftertone.apk
├── Aftertone.ipa
├── SHA256SUMS.txt
└── build-info.txt
```

`build-info.txt` records the source commit and version for the publishing script; it is local only. All build output is ignored by Git.

Before publishing, install the APK and the IPA on real devices, verify core flows and check the signing certificate. A debug-signed Android installation may need to be removed before installing the release APK, which erases its local data.

To verify the checksums manually:

```bash
(cd build/release && shasum -a 256 -c SHA256SUMS.txt)
```

## Publish to GitHub

After building and testing:

```bash
fvm dart run tool/release.dart
```

Or supply your own Markdown release notes:

```bash
fvm dart run tool/release.dart "$HOME/Downloads/aftertone-release-notes.md"
```

Without a notes file, GitHub generates release notes automatically. Keep custom notes outside the checkout (or in an already ignored location outside `build/`) so they do not dirty the working tree or disappear when Flutter cleans.

The script verifies the local assets and their recorded source commit, pushes `main` and the annotated version tag without force, then publishes a GitHub release marked as latest with the APK, IPA and checksum file. It refuses to overwrite an existing release or proceed when GitHub release availability cannot be confirmed. Both fetch and push remotes must point to the official repository. The title is `Aftertone v<version>`.

## Build and publish in one command

For a version that is ready to distribute:

```bash
fvm dart run tool/deploy.dart
```

With custom notes:

```bash
fvm dart run tool/deploy.dart "$HOME/Downloads/aftertone-release-notes.md"
```

This runs both scripts in order and publishes immediately on success. Use the separate build and release steps when you need to test the exact binaries before publication. No device tests, signing-key creation, source commits or version bumps are automated.

If publishing fails after pushing the tag, resolve the error and rerun `tool/release.dart` using the same build and source commit. A tag pointing to that commit can be reused. If GitHub has already created a draft release, inspect it and complete it manually (or remove only the failed draft before retrying). Do not delete or overwrite a published release to retry.

The stable asset filenames keep the README's latest-release links working for future versions.

## References

- [Flutter Android release guide](https://docs.flutter.dev/deployment/android)
- [Flutter iOS release guide](https://docs.flutter.dev/deployment/ios)
- [GitHub CLI release creation](https://cli.github.com/manual/gh_release_create)
- [SideStore](https://sidestore.io/)
