///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEnGb = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.enGb,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en-GB>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$common$en_GB common = Translations$common$en_GB._(_root);
	late final Translations$settings$en_GB settings = Translations$settings$en_GB._(_root);
	late final Translations$lyrics$en_GB lyrics = Translations$lyrics$en_GB._(_root);
}

// Path: common
class Translations$common$en_GB {
	Translations$common$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Clear search'
	String get clearSearch => 'Clear search';

	/// en-GB: 'Back'
	String get back => 'Back';

	/// en-GB: 'Cancel'
	String get cancel => 'Cancel';

	/// en-GB: 'Delete'
	String get delete => 'Delete';

	/// en-GB: 'Try again'
	String get retry => 'Try again';

	/// en-GB: 'Something went wrong'
	String get error => 'Something went wrong';

	/// en-GB: 'Loading...'
	String get loading => 'Loading...';

	/// en-GB: 'Loading content'
	String get loadingContent => 'Loading content';

	/// en-GB: 'Available'
	String get available => 'Available';

	/// en-GB: 'Unavailable'
	String get unavailable => 'Unavailable';

	/// en-GB: 'Not specified'
	String get notSpecified => 'Not specified';

	/// en-GB: 'No matching options'
	String get noMatchingOptions => 'No matching options';
}

// Path: settings
class Translations$settings$en_GB {
	Translations$settings$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Settings'
	String get title => 'Settings';

	/// en-GB: 'Customize the app and manage your data.'
	String get subtitle => 'Customize the app and manage your data.';

	/// en-GB: 'Customization'
	String get customization => 'Customization';

	/// en-GB: 'Data'
	String get data => 'Data';

	/// en-GB: 'Information'
	String get information => 'Information';

	/// en-GB: 'Appearance'
	String get appearance => 'Appearance';

	/// en-GB: 'App theme'
	String get theme => 'App theme';

	/// en-GB: 'Follow your device or choose your own theme.'
	String get themeDescription => 'Follow your device or choose your own theme.';

	/// en-GB: 'System'
	String get system => 'System';

	/// en-GB: 'Light'
	String get light => 'Light';

	/// en-GB: 'Dark'
	String get dark => 'Dark';

	/// en-GB: 'Matches your device appearance.'
	String get systemThemeDescription => 'Matches your device appearance.';

	/// en-GB: 'Bright surfaces and dark text.'
	String get lightThemeDescription => 'Bright surfaces and dark text.';

	/// en-GB: 'Dark surfaces and light text.'
	String get darkThemeDescription => 'Dark surfaces and light text.';

	/// en-GB: 'Could not save the app theme.'
	String get themeSaveError => 'Could not save the app theme.';

	/// en-GB: 'Language'
	String get language => 'Language';

	/// en-GB: 'App language'
	String get languageTitle => 'App language';

	/// en-GB: 'Choose the app language.'
	String get languageDescription => 'Choose the app language.';

	/// en-GB: 'Current app language'
	String get currentLanguage => 'Current app language';

	/// en-GB: 'Select language'
	String get selectLanguage => 'Select language';

	/// en-GB: 'Could not save the app language.'
	String get languageSaveError => 'Could not save the app language.';

	/// en-GB: 'English (UK)'
	String get languageName => 'English (UK)';

	/// en-GB: 'About'
	String get about => 'About';

	/// en-GB: 'Version, information and licenses'
	String get aboutSubtitle => 'Version, information and licenses';

	/// en-GB: 'Platforms'
	String get platforms => 'Platforms';

	/// en-GB: 'Android and iOS'
	String get platformNames => 'Android and iOS';

	/// en-GB: 'Not available'
	String get notAvailable => 'Not available';

	/// en-GB: 'Version'
	String get version => 'Version';

	/// en-GB: 'Build number'
	String get buildNumber => 'Build number';

	/// en-GB: 'Legal information'
	String get legal => 'Legal information';

	/// en-GB: 'Open source licenses'
	String get licenses => 'Open source licenses';

	/// en-GB: 'View licenses for the libraries used'
	String get licensesSubtitle => 'View licenses for the libraries used';

	/// en-GB: 'Find your words in music.'
	String get tagline => 'Find your words in music.';

	/// en-GB: 'Discover lyrics, save favourite songs and create cards to share.'
	String get aboutDescription => 'Discover lyrics, save favourite songs and create cards to share.';
}

// Path: lyrics
class Translations$lyrics$en_GB {
	Translations$lyrics$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Home'
	String get home => 'Home';

	/// en-GB: 'Search'
	String get search => 'Search';

	/// en-GB: 'Library'
	String get library => 'Library';

	/// en-GB: 'Find your words in music.'
	String get headline => 'Find your words in music.';

	/// en-GB: 'Discover lyrics, save the songs that stay with you and share the lines that matter.'
	String get intro => 'Discover lyrics, save the songs that stay with you and share the lines that matter.';

	/// en-GB: 'Recently viewed'
	String get recent => 'Recently viewed';

	/// en-GB: 'Songs you open will appear here.'
	String get noRecent => 'Songs you open will appear here.';

	/// en-GB: 'Recently searched'
	String get recentSearches => 'Recently searched';

	/// en-GB: 'Clear all'
	String get clearSearchHistory => 'Clear all';

	/// en-GB: 'Remove search'
	String get removeSearch => 'Remove search';

	/// en-GB: 'Song, artist or album'
	String get searchHint => 'Song, artist or album';

	/// en-GB: 'Find a song to read its lyrics.'
	String get searchPrompt => 'Find a song to read its lyrics.';

	/// en-GB: 'No songs found'
	String get noResults => 'No songs found';

	/// en-GB: 'Try a different title or artist.'
	String get tryDifferent => 'Try a different title or artist.';

	/// en-GB: 'Could not load lyrics. Check your connection and try again.'
	String get networkError => 'Could not load lyrics. Check your connection and try again.';

	/// en-GB: 'Saved songs'
	String get saved => 'Saved songs';

	/// en-GB: 'Your favourite songs will appear here.'
	String get noSaved => 'Your favourite songs will appear here.';

	/// en-GB: 'Saved lines'
	String get savedLines => 'Saved lines';

	/// en-GB: 'Save a selection of lyrics to revisit it here.'
	String get noLines => 'Save a selection of lyrics to revisit it here.';

	/// en-GB: 'Lyrics unavailable'
	String get noLyrics => 'Lyrics unavailable';

	/// en-GB: 'This track is instrumental.'
	String get instrumental => 'This track is instrumental.';

	/// en-GB: 'Tap lines to select them.'
	String get selectHint => 'Tap lines to select them.';

	/// en-GB: 'Create card'
	String get share => 'Create card';

	/// en-GB: 'Save lines'
	String get saveLines => 'Save lines';

	/// en-GB: 'Saved to your library.'
	String get savedMessage => 'Saved to your library.';

	/// en-GB: 'Could not save your changes.'
	String get saveError => 'Could not save your changes.';

	/// en-GB: 'Share studio'
	String get studio => 'Share studio';

	/// en-GB: 'Card'
	String get studioCardSection => 'Card';

	/// en-GB: 'Text'
	String get studioTextSection => 'Text';

	/// en-GB: 'Song details'
	String get studioSongSection => 'Song details';

	/// en-GB: 'Colours'
	String get palette => 'Colours';

	/// en-GB: 'Format'
	String get format => 'Format';

	/// en-GB: 'Square'
	String get square => 'Square';

	/// en-GB: 'Portrait'
	String get portrait => 'Portrait';

	/// en-GB: 'Story'
	String get story => 'Story';

	/// en-GB: 'More options'
	String get shareOptions => 'More options';

	/// en-GB: 'Save to gallery'
	String get saveImage => 'Save to gallery';

	/// en-GB: 'Copy lyrics'
	String get copyLyrics => 'Copy lyrics';

	/// en-GB: 'Lyrics copied.'
	String get copiedLyrics => 'Lyrics copied.';

	/// en-GB: 'Image saved to your gallery.'
	String get imageSaved => 'Image saved to your gallery.';

	/// en-GB: 'Could not save the image. Check photo permissions and try again.'
	String get imageSaveError => 'Could not save the image. Check photo permissions and try again.';

	/// en-GB: 'Share image'
	String get shareImage => 'Share image';

	/// en-GB: 'Share text'
	String get shareText => 'Share text';

	/// en-GB: 'Could not share this card.'
	String get shareError => 'Could not share this card.';

	/// en-GB: 'Clear selection'
	String get clearSelection => 'Clear selection';

	/// en-GB: 'Save song'
	String get favourite => 'Save song';

	/// en-GB: 'Remove saved song'
	String get unfavourite => 'Remove saved song';

	/// en-GB: 'Remove saved lines'
	String get removeLine => 'Remove saved lines';

	/// en-GB: 'Select up to 8 lines and 400 characters for a card.'
	String get selectionLimit => 'Select up to 8 lines and 400 characters for a card.';

	/// en-GB: 'Song not found'
	String get missingSong => 'Song not found';

	/// en-GB: 'Text size'
	String get fontSize => 'Text size';

	/// en-GB: 'Live preview'
	String get preview => 'Live preview';

	/// en-GB: 'Expand preview'
	String get expandPreview => 'Expand preview';

	/// en-GB: 'Layout'
	String get layout => 'Layout';

	/// en-GB: 'Classic'
	String get layoutClassic => 'Classic';

	/// en-GB: 'Editorial'
	String get layoutEditorial => 'Editorial';

	/// en-GB: 'Minimal'
	String get layoutMinimal => 'Minimal';

	/// en-GB: 'Ink'
	String get paletteInk => 'Ink';

	/// en-GB: 'Violet'
	String get paletteViolet => 'Violet';

	/// en-GB: 'Sand'
	String get paletteSand => 'Sand';

	/// en-GB: 'Tide'
	String get paletteTide => 'Tide';

	/// en-GB: 'Rose'
	String get paletteRose => 'Rose';

	/// en-GB: 'Slate'
	String get paletteSlate => 'Slate';

	/// en-GB: 'Framed'
	String get layoutFramed => 'Framed';

	/// en-GB: 'Liner notes'
	String get layoutLinerNotes => 'Liner notes';

	/// en-GB: 'Moss'
	String get paletteMoss => 'Moss';

	/// en-GB: 'Amber'
	String get paletteAmber => 'Amber';

	/// en-GB: 'Album name'
	String get includeAlbum => 'Album name';

	/// en-GB: 'Text style'
	String get textStyle => 'Text style';

	/// en-GB: 'Bold'
	String get bold => 'Bold';

	/// en-GB: 'Italic'
	String get italic => 'Italic';

	/// en-GB: 'Underline'
	String get underline => 'Underline';

	/// en-GB: 'Strikethrough'
	String get strikethrough => 'Strikethrough';
}

/// The flat map containing all translations for locale <en-GB>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.clearSearch' => 'Clear search',
			'common.back' => 'Back',
			'common.cancel' => 'Cancel',
			'common.delete' => 'Delete',
			'common.retry' => 'Try again',
			'common.error' => 'Something went wrong',
			'common.loading' => 'Loading...',
			'common.loadingContent' => 'Loading content',
			'common.available' => 'Available',
			'common.unavailable' => 'Unavailable',
			'common.notSpecified' => 'Not specified',
			'common.noMatchingOptions' => 'No matching options',
			'settings.title' => 'Settings',
			'settings.subtitle' => 'Customize the app and manage your data.',
			'settings.customization' => 'Customization',
			'settings.data' => 'Data',
			'settings.information' => 'Information',
			'settings.appearance' => 'Appearance',
			'settings.theme' => 'App theme',
			'settings.themeDescription' => 'Follow your device or choose your own theme.',
			'settings.system' => 'System',
			'settings.light' => 'Light',
			'settings.dark' => 'Dark',
			'settings.systemThemeDescription' => 'Matches your device appearance.',
			'settings.lightThemeDescription' => 'Bright surfaces and dark text.',
			'settings.darkThemeDescription' => 'Dark surfaces and light text.',
			'settings.themeSaveError' => 'Could not save the app theme.',
			'settings.language' => 'Language',
			'settings.languageTitle' => 'App language',
			'settings.languageDescription' => 'Choose the app language.',
			'settings.currentLanguage' => 'Current app language',
			'settings.selectLanguage' => 'Select language',
			'settings.languageSaveError' => 'Could not save the app language.',
			'settings.languageName' => 'English (UK)',
			'settings.about' => 'About',
			'settings.aboutSubtitle' => 'Version, information and licenses',
			'settings.platforms' => 'Platforms',
			'settings.platformNames' => 'Android and iOS',
			'settings.notAvailable' => 'Not available',
			'settings.version' => 'Version',
			'settings.buildNumber' => 'Build number',
			'settings.legal' => 'Legal information',
			'settings.licenses' => 'Open source licenses',
			'settings.licensesSubtitle' => 'View licenses for the libraries used',
			'settings.tagline' => 'Find your words in music.',
			'settings.aboutDescription' => 'Discover lyrics, save favourite songs and create cards to share.',
			'lyrics.home' => 'Home',
			'lyrics.search' => 'Search',
			'lyrics.library' => 'Library',
			'lyrics.headline' => 'Find your words in music.',
			'lyrics.intro' => 'Discover lyrics, save the songs that stay with you and share the lines that matter.',
			'lyrics.recent' => 'Recently viewed',
			'lyrics.noRecent' => 'Songs you open will appear here.',
			'lyrics.recentSearches' => 'Recently searched',
			'lyrics.clearSearchHistory' => 'Clear all',
			'lyrics.removeSearch' => 'Remove search',
			'lyrics.searchHint' => 'Song, artist or album',
			'lyrics.searchPrompt' => 'Find a song to read its lyrics.',
			'lyrics.noResults' => 'No songs found',
			'lyrics.tryDifferent' => 'Try a different title or artist.',
			'lyrics.networkError' => 'Could not load lyrics. Check your connection and try again.',
			'lyrics.saved' => 'Saved songs',
			'lyrics.noSaved' => 'Your favourite songs will appear here.',
			'lyrics.savedLines' => 'Saved lines',
			'lyrics.noLines' => 'Save a selection of lyrics to revisit it here.',
			'lyrics.noLyrics' => 'Lyrics unavailable',
			'lyrics.instrumental' => 'This track is instrumental.',
			'lyrics.selectHint' => 'Tap lines to select them.',
			'lyrics.share' => 'Create card',
			'lyrics.saveLines' => 'Save lines',
			'lyrics.savedMessage' => 'Saved to your library.',
			'lyrics.saveError' => 'Could not save your changes.',
			'lyrics.studio' => 'Share studio',
			'lyrics.studioCardSection' => 'Card',
			'lyrics.studioTextSection' => 'Text',
			'lyrics.studioSongSection' => 'Song details',
			'lyrics.palette' => 'Colours',
			'lyrics.format' => 'Format',
			'lyrics.square' => 'Square',
			'lyrics.portrait' => 'Portrait',
			'lyrics.story' => 'Story',
			'lyrics.shareOptions' => 'More options',
			'lyrics.saveImage' => 'Save to gallery',
			'lyrics.copyLyrics' => 'Copy lyrics',
			'lyrics.copiedLyrics' => 'Lyrics copied.',
			'lyrics.imageSaved' => 'Image saved to your gallery.',
			'lyrics.imageSaveError' => 'Could not save the image. Check photo permissions and try again.',
			'lyrics.shareImage' => 'Share image',
			'lyrics.shareText' => 'Share text',
			'lyrics.shareError' => 'Could not share this card.',
			'lyrics.clearSelection' => 'Clear selection',
			'lyrics.favourite' => 'Save song',
			'lyrics.unfavourite' => 'Remove saved song',
			'lyrics.removeLine' => 'Remove saved lines',
			'lyrics.selectionLimit' => 'Select up to 8 lines and 400 characters for a card.',
			'lyrics.missingSong' => 'Song not found',
			'lyrics.fontSize' => 'Text size',
			'lyrics.preview' => 'Live preview',
			'lyrics.expandPreview' => 'Expand preview',
			'lyrics.layout' => 'Layout',
			'lyrics.layoutClassic' => 'Classic',
			'lyrics.layoutEditorial' => 'Editorial',
			'lyrics.layoutMinimal' => 'Minimal',
			'lyrics.paletteInk' => 'Ink',
			'lyrics.paletteViolet' => 'Violet',
			'lyrics.paletteSand' => 'Sand',
			'lyrics.paletteTide' => 'Tide',
			'lyrics.paletteRose' => 'Rose',
			'lyrics.paletteSlate' => 'Slate',
			'lyrics.layoutFramed' => 'Framed',
			'lyrics.layoutLinerNotes' => 'Liner notes',
			'lyrics.paletteMoss' => 'Moss',
			'lyrics.paletteAmber' => 'Amber',
			'lyrics.includeAlbum' => 'Album name',
			'lyrics.textStyle' => 'Text style',
			'lyrics.bold' => 'Bold',
			'lyrics.italic' => 'Italic',
			'lyrics.underline' => 'Underline',
			'lyrics.strikethrough' => 'Strikethrough',
			_ => null,
		};
	}
}
