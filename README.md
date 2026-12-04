<div align="center">
  <img src="assets/branding/aftertone-logo.png" alt="Aftertone" width="460" />

  **Some lyrics stay with you.**

  A simple lyrics discovery and sharing app for Android and iOS.
</div>

## About Aftertone

Aftertone makes it easy to find, save, and share the lyrics that mean something to you. Search for a song, select your favourite lines, and turn them into a personalized lyric card. Built with a clean interface in Croatian and English, with your library stored locally on your device.

## Features

- **Find songs quickly** — search for songs and artists using [LRCLIB](https://lrclib.net/).
- **Read lyrics** — open a song and select the lines that resonate with you.
- **Create lyric cards** — choose a colour palette, text size, and square, portrait, or story layout.
- **Share your favourite lines** — choose a square, portrait, or story-sized image, save it to your gallery, copy lyrics, or share through your device.
- **Keep a personal library** — save songs and lyric excerpts, and revisit recently opened songs.
- **Make it your own** — switch between light, dark, and system appearance.

## Run the app

Install [Flutter](https://flutter.dev/) and [FVM](https://fvm.app/), then open the project folder in your terminal:

```bash
fvm install
fvm flutter pub get
fvm dart run slang
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter run
```

For iOS, use a Mac with Xcode installed, connect your iPhone, and configure your signing team in `ios/Runner.xcworkspace` if prompted.

To build an Android APK:

```bash
fvm flutter build apk --release
```

The APK will be at `build/app/outputs/flutter-apk/app-release.apk`.

To regenerate launcher icons after changing the artwork:

```bash
fvm dart run launcher_icons
```

## Code generation

Immutable data models and JSON serialization are managed with [Freezed](https://pub.dev/packages/freezed) and [json_serializable](https://pub.dev/packages/json_serializable).
Generated Dart files are located in the `generated/` directory next to their source files.
After updating a model, regenerate its implementation:

```bash
fvm dart run build_runner build --delete-conflicting-outputs
```

## Localization

Translations are managed with [Slang](https://pub.dev/packages/slang_flutter).

Supported locales:

- English (UK) (`en_GB`) — default app language and base locale for translations.
- Croatian (`hr_HR`).

Translation files are located in `lib/src/core/localization/` and follow the
`<language>_<COUNTRY>.i18n.json` naming convention (e.g. `en_GB.i18n.json`).
Keep translation keys grouped by feature and consistent across locales.
Generated Dart files are located in `lib/src/core/localization/generated/`.
Cardinal plural rules are provided by `intl` for all supported locales.

Use `context.t` in widgets so they rebuild on language changes, or `t` when a
build context is unavailable. After updating translations, regenerate the
Dart API and check for missing keys:

```bash
fvm dart run slang
fvm dart run slang analyze
```

When adding a locale, add its translation file and set `settings.languageName`
to its name in that language, including the region where useful. The language
settings list and flags are derived automatically from the generated locales.
Update native permission translations as needed and the list above.

## Architecture

Aftertone uses feature-first folders with Riverpod for dependency injection and
state management. Each feature uses `models/`, `services/`, `repositories/`,
`providers/`, `controllers/`, `screens/`, and `widgets/` as needed. Generated
model files stay in `models/generated/`. Keep responsibilities separate:

- **API client** — shared Dio configuration, request execution, cancellation
  and bounded debug logging. Each external API has its own configured client.
- **API services** — endpoint paths, request parameters, response decoding and
  API-specific status handling (e.g. `LyricsService` for LRCLIB).
- **Repositories** — caching, local persistence and data-source coordination.
- **Providers and controllers** — dependency lifetimes and feature state.
- **Screens and widgets** — presentation, user interactions and UI feedback.

The share studio uses `WidgetImageRenderer` to capture a visible
`RepaintBoundary` as PNG bytes, and `ShareService` for system sharing, gallery
access and clipboard operations. `LyricCardFormat` owns the logical and export
dimensions. Keep platform operations out of widget implementations where
practical, while leaving navigation, layout and permission feedback in the UI.

Use `Debouncer` for trailing-edge delays that can be cancelled by the owning
provider or controller. Cancel both the pending wait and the associated network
request when a search is superseded or disposed.

Use `AppSkeleton` and feature-specific placeholder layouts for loading content.
For short, blocking operations such as exporting or saving a card, use
`AppLoading.run` and the app-wide `AppLoadingHost`. Loading visuals follow the
active theme, respect reduced motion and do not require another package.
Do not wrap permission prompts or native share sheets in a blocking overlay.

## API access

Lyrics are retrieved from [LRCLIB](https://lrclib.net/). Search uses the lightweight v2 endpoint. Full lyrics are fetched by track ID when a song is opened and is not already cached. An internet connection is required for uncached lyrics and searches. The local library stores song IDs, titles, artists, albums, and saved excerpts; complete songs are cached in memory for the current session. Saved excerpts can be read and shared offline. HTTP routes, query parameters, response previews, status codes, and timings are logged in debug builds only. Full lyric fields are omitted from logs.

Cards are shared using the native share sheet, without social developer accounts or API credentials. Story (1080 × 1920), portrait (1080 × 1350), and square (1080 × 1080) PNG exports can also be saved to the device gallery. The user selects a destination in the system share sheet or manually uploads the saved image. Gallery exports use [Gal](https://pub.dev/packages/gal), with permissions managed by [permission_handler](https://pub.dev/packages/permission_handler). On iOS, Aftertone requests add-only photo access; on Android, legacy storage access is requested only when required.

Public distribution requires appropriate rights to display and share copyrighted lyrics; free API access does not grant those rights.
