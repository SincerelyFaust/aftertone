<div align="center">
  <img src="assets/branding/aftertone-logo.png" alt="Aftertone" width="360" />
  <p><em>Find your words in music.</em></p>
  <p>An open-source lyrics app for discovering songs, saving meaningful lyrics, and creating shareable lyric cards. Built with Flutter.</p>
</div>

## Downloads

- **[Download for Android (.apk)](https://github.com/sincerelyfaust/aftertone/releases/latest/download/Aftertone.apk)** — open the APK on your device and allow installation from the downloading app if prompted.
- **[Download for iOS (.ipa)](https://github.com/sincerelyfaust/aftertone/releases/latest/download/Aftertone.ipa)** — an unsigned IPA for sideloading with [SideStore](https://sidestore.io/). Follow the [SideStore setup guide](https://docs.sidestore.io/docs/installation/install) before installing. Apps signed with a free Apple Account need to be refreshed every seven days.

See [GitHub Releases](https://github.com/sincerelyfaust/aftertone/releases) for release notes and checksums.

## Features

- Discover songs by title, artist or album and read their lyrics.
- Build a personal library of favourite songs and saved lyric excerpts.
- Turn meaningful lyrics into shareable cards in square, portrait and story formats.

Your library and search history are stored locally, without an account. Searching and retrieving uncached lyrics require an internet connection.

## Screenshots

| Home | Search | Lyrics | Library | Share Studio | Settings | About |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/home.png" alt="Home screen" width="150" /> | <img src="docs/screenshots/search.png" alt="Search screen" width="150" /> | <img src="docs/screenshots/lyrics.png" alt="Lyrics screen" width="150" /> | <img src="docs/screenshots/library.png" alt="Library screen" width="150" /> | <img src="docs/screenshots/share-studio.png" alt="Share Studio screen" width="150" /> | <img src="docs/screenshots/settings.png" alt="Settings screen" width="150" /> | <img src="docs/screenshots/about.png" alt="About screen" width="150" /> |
| Rediscover recently viewed songs. | Find songs and their lyrics. | Read lyrics and select meaningful lines. | Keep favourite songs and saved lines. | Create and share lyric cards. | Make Aftertone your own. | App information and open-source licences. |

## Getting started

Install [FVM](https://fvm.app/) and set up your [Flutter development environment](https://docs.flutter.dev/get-started/install). From the repository root, run:

```bash
fvm install
fvm flutter pub get
fvm flutter run
```

The Flutter version is pinned in [`.fvmrc`](.fvmrc). For iOS development, a Mac with Xcode is required; configure signing if prompted.

## Contributing

Contributions are welcome. Please read the [contribution guidelines](CONTRIBUTING.md) before submitting a pull request.

For bug reports and feature requests, open an [issue](https://github.com/sincerelyfaust/aftertone/issues).

## License

Aftertone is licensed under the [MIT License](LICENSE).

Lyrics and song metadata are provided by [LRCLIB](https://lrclib.net/). Song lyrics remain subject to their respective rights holders’ copyrights; the software licence does not grant rights to reproduce or redistribute them.
