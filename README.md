<div align="center">
  <img src="assets/branding/aftertone-logo.png" alt="Aftertone" width="360" />
  <p><em>Find your words in music.</em></p>
  <p>An open-source lyrics app for discovering songs, saving meaningful lyrics, and creating shareable lyric cards. Built with Flutter.</p>
</div>

## Features

- Discover songs by title, artist or album and read their lyrics.
- Build a personal library of favourite songs and saved lyric excerpts.
- Turn meaningful lyrics into shareable cards in square, portrait and story formats.

Your library and search history are stored locally, without an account. Searching and retrieving uncached lyrics require an internet connection.

## Screenshots

<div align="center">
  <img src="docs/screenshots/home.png" alt="Home" width="180" />
  <img src="docs/screenshots/search.png" alt="Search" width="180" />
  <img src="docs/screenshots/library.png" alt="Library" width="180" />
</div>
<div align="center">
  <img src="docs/screenshots/share-studio.png" alt="Share Studio" width="180" />
  <img src="docs/screenshots/settings.png" alt="Settings" width="180" />
</div>

## Getting started

Aftertone is a personal, source-only project for Android and iOS. No prebuilt downloads or app-store releases are provided.

Install [FVM](https://fvm.app/) and set up your [Flutter development environment](https://docs.flutter.dev/get-started/install). From the repository root, run:

```bash
fvm install
fvm flutter pub get
fvm flutter run
```

The Flutter version is pinned in [`.fvmrc`](.fvmrc). For iOS development, a Mac with Xcode is required; configure signing if prompted.

## Contributing

Bug reports, translations and code contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for development and code generation instructions, and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) for community expectations.

Report security vulnerabilities as described in [SECURITY.md](SECURITY.md).

## Acknowledgements and licence

- Lyrics and song metadata are retrieved from [LRCLIB](https://lrclib.net/).
- The [Inter](https://rsms.me/inter/) font is distributed under the [SIL Open Font License](assets/fonts/Inter/OFL.txt).
- Third-party libraries retain their respective licences.

Aftertone's source code is licensed under the [MIT License](LICENSE). Song lyrics remain subject to their respective rights holders' copyrights; neither this licence nor access to LRCLIB grants permission to reproduce or redistribute them.
