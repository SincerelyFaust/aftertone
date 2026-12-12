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

Resolve relevant Android and iOS tooling issues before building. The scripts use the existing FVM configuration and do not install system tools or change your signing settings.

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
./scripts/release-context.sh
```

The script uses the nearest reachable version tag by default and requires a stable release tag. To select a specific previous release or change the output directory:

```bash
./scripts/release-context.sh v1.0.0
./scripts/release-context.sh v1.0.0 "$HOME/Desktop"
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

## Build

From the repository root:

```bash
./scripts/build.sh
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
./scripts/release.sh
```

Or supply your own Markdown release notes:

```bash
./scripts/release.sh "$HOME/Downloads/aftertone-release-notes.md"
```

Without a notes file, GitHub generates release notes automatically. Keep custom notes outside the checkout (or in an already ignored location outside `build/`) so they do not dirty the working tree or disappear when Flutter cleans.

The script verifies the local assets and their recorded source commit, pushes `main` and the annotated version tag without force, then publishes a GitHub release marked as latest with the APK, IPA and checksum file. It refuses to overwrite an existing release. The title is `Aftertone v<version>`.

## Build and publish in one command

For a version that is ready to distribute:

```bash
./scripts/deploy.sh
```

With custom notes:

```bash
./scripts/deploy.sh "$HOME/Downloads/aftertone-release-notes.md"
```

This runs both scripts in order and publishes immediately on success. Use the separate build and release steps when you need to test the exact binaries before publication. No device tests, signing-key creation, source commits or version bumps are automated.

If publishing fails after pushing the tag, resolve the error and rerun `release.sh` using the same build and source commit. A tag pointing to that commit can be reused. If GitHub has already created a draft release, inspect it and complete it manually (or remove only the failed draft before retrying). Do not delete or overwrite a published release to retry.

The stable asset filenames keep the README's latest-release links working for future versions.

## References

- [Flutter Android release guide](https://docs.flutter.dev/deployment/android)
- [Flutter iOS release guide](https://docs.flutter.dev/deployment/ios)
- [GitHub CLI release creation](https://cli.github.com/manual/gh_release_create)
- [SideStore](https://sidestore.io/)
