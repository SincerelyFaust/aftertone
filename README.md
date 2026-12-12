<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/branding/vector/aftertone-logo-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="assets/branding/vector/aftertone-logo-light.svg" />
    <img src="assets/branding/vector/aftertone-logo-light.svg" alt="Aftertone" width="250" />
  </picture>
  <br /><br />
  <p><em>Find your words in music.</em></p>
  <p>An open-source lyrics app for discovering songs, saving meaningful lyrics, and creating shareable lyric cards. Built with Flutter.</p>
  <p>
    <a href="https://aftertone.marinhedes.com/download/android"><strong>Android (.apk)</strong></a> ·
    <a href="https://aftertone.marinhedes.com/download/ios"><strong>iOS (.ipa)</strong></a> ·
    <a href="https://aftertone.marinhedes.com/download">All releases</a> ·
    <a href="https://aftertone.marinhedes.com">Website</a>
  </p>
  <p><sub>Android: install the APK directly. iOS: unsigned IPA for sideloading with <a href="https://docs.sidestore.io/docs/installation/install">SideStore</a>.</sub></p>
</div>

## Features

- **Discover music** — find songs by title, artist or album and explore their lyrics, powered by LRCLIB.
- **Make it personal** — keep your favourite songs and save the lines that resonate with you in your own library.
- **Create and share** — turn meaningful lyrics into personalised cards with custom layouts, colour palettes and typography. Share them with others or save them to your photo library.
- **Keep what matters** — back up and restore your library, listening history and preferences whenever you need to.

Aftertone is free, open-source and requires no account. Your personal data stays on your device, and your library is yours to keep.

## Screenshots

| Home | Recent searches | Search | Lyrics | Library | Share Studio | Settings | Backup | About |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/home.png" alt="Home screen" width="150" /> | <img src="docs/screenshots/recent-searches.png" alt="Recent searches screen" width="150" /> | <img src="docs/screenshots/search.png" alt="Search screen" width="150" /> | <img src="docs/screenshots/lyrics.png" alt="Lyrics screen" width="150" /> | <img src="docs/screenshots/library.png" alt="Library screen" width="150" /> | <img src="docs/screenshots/share-studio.png" alt="Share Studio screen" width="150" /> | <img src="docs/screenshots/settings.png" alt="Settings screen" width="150" /> | <img src="docs/screenshots/backup-restore.png" alt="Backup screen" width="150" /> | <img src="docs/screenshots/about.png" alt="About screen" width="150" /> |
| Rediscover recently viewed songs. | Revisit previous searches. | Find songs by title, artist or album. | Read lyrics and select meaningful lines. | Keep favourite songs and saved lines. | Create and share lyric cards. | Choose your theme and language. | Back up and restore your personal library. | View app information and open-source licences. |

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

See [BUILD.md](BUILD.md) for release signing, building and publishing.

## Contributing

Contributions are welcome. Please read the [contribution guidelines](CONTRIBUTING.md) before submitting a pull request.

For bug reports and feature requests, open an [issue](https://github.com/SincerelyFaust/aftertone/issues).

## License

Aftertone is licensed under the [MIT License](LICENSE).

Lyrics and song metadata are provided by [LRCLIB](https://lrclib.net/). Song lyrics remain subject to their respective rights holders’ copyrights; the software licence does not grant rights to reproduce or redistribute them.
