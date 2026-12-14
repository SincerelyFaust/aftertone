# Contributing to Aftertone

Aftertone is a personal open-source Flutter application. Bug fixes, accessibility improvements, translations and focused feature contributions are welcome.

## Before contributing

- Search existing issues before opening a new one.
- Discuss larger features, dependencies or architectural changes in an issue before implementing them.
- Keep pull requests focused and explain the reason for the change.

## Development

Install [FVM](https://fvm.app/) and configure Flutter for Android or iOS. Use the SDK pinned in `.fvmrc` rather than changing the project's SDK to match your local installation.

```bash
fvm install
fvm flutter pub get
fvm flutter run
```

After changing models, database tables or translation files, regenerate and commit the affected generated files:

```bash
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm dart run slang analyze
fvm dart format lib
fvm flutter analyze
```

Use static analysis and manual verification on a device or emulator for application changes. For changes to project tooling under `tool/`, run `fvm dart format tool` and `fvm dart analyze tool`, and verify the affected commands locally without publishing a release. For UI changes, check light and dark themes and both supported languages where relevant.

## Code organisation

- Keep features under `lib/src/features/`, with the main screen at the feature root and secondary screens in `screens/`.
- Use responsibility-based folders (`models/`, `providers/`, `controllers/`, `repositories/`, `services/`, `widgets/`) only where needed.
- Keep shared infrastructure in `core/`, shared UI in `widgets/`, and routing and theme definitions in their respective directories.
- Use Riverpod for dependency injection and state, GoRouter for navigation, and the shared Dio API client for networking.
- Keep API-specific configuration in services or providers, and caching and persistence in repositories.
- Use Drift for persistent library, history and cached remote content, and SharedPreferences for app preferences. Keep disposable cache tables independent of user-owned data. Keep table declarations in `core/storage/app_database.dart`, and let `build_runner` and `source_gen:combining_builder` generate `core/storage/generated/app_database.g.dart`. Commit the generated output; do not edit it by hand. Keep database schema changes versioned and migrate released data before accessing it.
- Expose feature repository interfaces with `Local...Repository` implementations for Drift. Observe stored data with reactive queries (`watch()`) instead of manually maintaining copies of database state.
- Use Freezed and JSON serialization for applicable models, with generated files in adjacent `generated/` directories.
- Keep portable backups versioned and independent of the database schema. Validate the entire backup before modifying data, restore selected library and history categories in a transaction, and exclude disposable cache data and migration markers.
- Follow existing Dart conventions, lint rules and `const new` constructor style.
- Use Material `ColorScheme` roles for UI colours. Preserve original branding assets, reusable widgets and existing accessibility behaviour.
- Avoid unnecessary dependencies, backend services, account requirements or compatibility code for unreleased versions.

## Translations

Translation sources live in `i18n/`. English (UK) (`en_GB`) is the base locale; Croatian (`hr_HR`) is also supported.

Keep translation keys consistent across locales. Use `context.t` in widgets so language changes trigger rebuilds. When adding a language, supply its native `settings.languageName`, regenerate the translations, and check native permission strings where relevant.

## API and content

Search uses LRCLIB's lightweight v2 endpoint; full lyrics are retrieved by ID on demand. Lyrics and search responses are cached in Drift, refreshed on demand and available as a fallback for temporary network failures. Keep favourite lyrics protected from automatic eviction, bound the other cache entries and never clear personal library data when clearing the cache. Respect API limits, preserve cancellation and avoid unnecessary requests. Do not commit credentials, private logs, user data or copyrighted lyric fixtures without permission.

## Pull requests

Include a short summary, verification performed, and screenshots for visible changes when useful. Clearly identify checks you could not run. Contributions are submitted under the repository's [MIT License](LICENSE).
