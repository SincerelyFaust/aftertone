<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/branding/vector/aftertone-logo-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="assets/branding/vector/aftertone-logo-light.svg" />
    <img src="assets/branding/vector/aftertone-logo-light.svg" alt="Aftertone" width="250" />
  </picture>
  <br /><br />
  <p><em>Find your words in music.</em></p>
  <p>An open-source lyrics app for discovering songs, saving meaningful lyrics, and creating shareable lyric cards.</p>
  <p>
    <a href="https://aftertone.marinhedes.com/download/android"><strong>Android (.apk)</strong></a> ·
    <a href="https://aftertone.marinhedes.com/download/ios"><strong>iOS (.ipa)</strong></a> ·
    <a href="https://aftertone.marinhedes.com/download">All releases</a> ·
    <a href="https://aftertone.marinhedes.com">Website</a>
  </p>
  <p><sub>Android: install the APK directly. iOS: unsigned IPA for sideloading with <a href="https://docs.sidestore.io/docs/installation/install">SideStore</a>.</sub></p>
</div>

## Features

- Discover songs by title, artist or album.
- Read synchronised and plain lyrics.
- Save favourite songs and meaningful lyric excerpts to your personal library.
- Create personalised lyric cards with custom layouts, colour palettes, typography and image formats.
- Share lyrics as text or images, or save lyric cards to your photo library.

Aftertone is free and open-source, requires no account and stores your personal library locally on your device.

## Getting started

Install [FVM](https://fvm.app/) and set up your [Flutter development environment](https://docs.flutter.dev/get-started/install). From the repository root, run:

```bash
fvm install
fvm flutter pub get
fvm dart run slang
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter run
```

The Flutter version is pinned in [`.fvmrc`](.fvmrc). For iOS development, a Mac with Xcode is required; configure signing if prompted.

See [BUILD.md](BUILD.md) for the Dart-based build, release and screenshot tools, including signing and publishing instructions.

## Contributing

Contributions are welcome. Please read the [contribution guidelines](CONTRIBUTING.md) before submitting a pull request.

For bug reports and feature requests, open an [issue](https://github.com/SincerelyFaust/aftertone/issues).

## License

Aftertone is licensed under the [MIT License](LICENSE).

Lyrics and song metadata are provided by [LRCLIB](https://lrclib.net/). Song lyrics remain subject to their respective rights holders’ copyrights; the software licence does not grant rights to reproduce or redistribute them.
