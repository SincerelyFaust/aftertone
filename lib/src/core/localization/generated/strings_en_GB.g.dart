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
	late final Translations$home$en_GB home = Translations$home$en_GB._(_root);
	late final Translations$search$en_GB search = Translations$search$en_GB._(_root);
	late final Translations$library$en_GB library = Translations$library$en_GB._(_root);
	late final Translations$lyrics$en_GB lyrics = Translations$lyrics$en_GB._(_root);
	late final Translations$shareStudio$en_GB shareStudio = Translations$shareStudio$en_GB._(_root);
	late final Translations$settings$en_GB settings = Translations$settings$en_GB._(_root);
	late final Translations$updates$en_GB updates = Translations$updates$en_GB._(_root);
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

	/// en-GB: 'Find your words in music.'
	String get tagline => 'Find your words in music.';

	/// en-GB: 'Could not save your changes.'
	String get saveError => 'Could not save your changes.';

	/// en-GB: 'Could not load content. Try again.'
	String get loadError => 'Could not load content. Try again.';
}

// Path: home
class Translations$home$en_GB {
	Translations$home$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Home'
	String get title => 'Home';

	/// en-GB: 'Discover lyrics, save the songs that stay with you and share the lines that matter.'
	String get intro => 'Discover lyrics, save the songs that stay with you and share the lines that matter.';

	late final Translations$home$recent$en_GB recent = Translations$home$recent$en_GB._(_root);
}

// Path: search
class Translations$search$en_GB {
	Translations$search$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Search'
	String get title => 'Search';

	late final Translations$search$history$en_GB history = Translations$search$history$en_GB._(_root);

	/// en-GB: 'Song, artist or album'
	String get hint => 'Song, artist or album';

	/// en-GB: 'Find a song to read its lyrics.'
	String get prompt => 'Find a song to read its lyrics.';

	late final Translations$search$results$en_GB results = Translations$search$results$en_GB._(_root);
}

// Path: library
class Translations$library$en_GB {
	Translations$library$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Library'
	String get title => 'Library';

	late final Translations$library$savedSongs$en_GB savedSongs = Translations$library$savedSongs$en_GB._(_root);
	late final Translations$library$savedLines$en_GB savedLines = Translations$library$savedLines$en_GB._(_root);

	/// en-GB: 'Saved to your library.'
	String get savedMessage => 'Saved to your library.';
}

// Path: lyrics
class Translations$lyrics$en_GB {
	Translations$lyrics$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Could not reach the lyrics service. Check your internet connection and try again.'
	String get networkError => 'Could not reach the lyrics service. Check your internet connection and try again.';

	/// en-GB: 'The request timed out. Try again in a moment.'
	String get timeoutError => 'The request timed out. Try again in a moment.';

	/// en-GB: 'The lyrics service is temporarily unavailable. Try again later.'
	String get serviceError => 'The lyrics service is temporarily unavailable. Try again later.';

	/// en-GB: 'Too many requests. Wait a moment before trying again.'
	String get rateLimitError => 'Too many requests. Wait a moment before trying again.';

	/// en-GB: 'Could not establish a secure connection to the lyrics service.'
	String get secureConnectionError => 'Could not establish a secure connection to the lyrics service.';

	/// en-GB: 'Lyrics unavailable'
	String get unavailable => 'Lyrics unavailable';

	/// en-GB: 'This track is instrumental.'
	String get instrumental => 'This track is instrumental.';

	late final Translations$lyrics$selection$en_GB selection = Translations$lyrics$selection$en_GB._(_root);
	late final Translations$lyrics$favourite$en_GB favourite = Translations$lyrics$favourite$en_GB._(_root);

	/// en-GB: 'Song not found'
	String get missingSong => 'Song not found';
}

// Path: shareStudio
class Translations$shareStudio$en_GB {
	Translations$shareStudio$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Share studio'
	String get title => 'Share studio';

	late final Translations$shareStudio$preview$en_GB preview = Translations$shareStudio$preview$en_GB._(_root);
	late final Translations$shareStudio$card$en_GB card = Translations$shareStudio$card$en_GB._(_root);
	late final Translations$shareStudio$text$en_GB text = Translations$shareStudio$text$en_GB._(_root);
	late final Translations$shareStudio$song$en_GB song = Translations$shareStudio$song$en_GB._(_root);
	late final Translations$shareStudio$actions$en_GB actions = Translations$shareStudio$actions$en_GB._(_root);
	late final Translations$shareStudio$feedback$en_GB feedback = Translations$shareStudio$feedback$en_GB._(_root);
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

	/// en-GB: 'Data and storage'
	String get data => 'Data and storage';

	/// en-GB: 'Information'
	String get information => 'Information';

	/// en-GB: 'Appearance'
	String get appearance => 'Appearance';

	late final Translations$settings$theme$en_GB theme = Translations$settings$theme$en_GB._(_root);
	late final Translations$settings$language$en_GB language = Translations$settings$language$en_GB._(_root);
	late final Translations$settings$cache$en_GB cache = Translations$settings$cache$en_GB._(_root);
	late final Translations$settings$backup$en_GB backup = Translations$settings$backup$en_GB._(_root);
	late final Translations$settings$about$en_GB about = Translations$settings$about$en_GB._(_root);
}

// Path: updates
class Translations$updates$en_GB {
	Translations$updates$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Check for updates'
	String get check => 'Check for updates';

	/// en-GB: 'Check for updates ($seconds s)'
	String checkCooldown({required Object seconds}) => 'Check for updates (${seconds} s)';

	/// en-GB: 'Look for a newer version of Aftertone.'
	String get checkDescription => 'Look for a newer version of Aftertone.';

	/// en-GB: 'Checking for updates...'
	String get checking => 'Checking for updates...';

	/// en-GB: 'Update available'
	String get available => 'Update available';

	/// en-GB: 'You are using the latest version of Aftertone.'
	String get upToDate => 'You are using the latest version of Aftertone.';

	/// en-GB: 'Could not check for updates. Check your connection and try again.'
	String get checkError => 'Could not check for updates. Check your connection and try again.';

	/// en-GB: 'What's new'
	String get whatsNew => 'What\'s new';

	/// en-GB: 'View release'
	String get viewRelease => 'View release';

	/// en-GB: 'Not now'
	String get notNow => 'Not now';

	/// en-GB: 'Skip this version'
	String get skipVersion => 'Skip this version';

	/// en-GB: 'Download update'
	String get download => 'Download update';

	/// en-GB: 'Could not open the release link. Try again.'
	String get openError => 'Could not open the release link. Try again.';

	/// en-GB: 'Download the APK and install it over the existing app to keep your library.'
	String get androidInstructions => 'Download the APK and install it over the existing app to keep your library.';

	/// en-GB: 'Download the unsigned IPA and import it into SideStore without uninstalling Aftertone.'
	String get iosInstructions => 'Download the unsigned IPA and import it into SideStore without uninstalling Aftertone.';
}

// Path: home.recent
class Translations$home$recent$en_GB {
	Translations$home$recent$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Recently viewed'
	String get title => 'Recently viewed';

	/// en-GB: 'Songs you open will appear here.'
	String get empty => 'Songs you open will appear here.';
}

// Path: search.history
class Translations$search$history$en_GB {
	Translations$search$history$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Recently searched'
	String get title => 'Recently searched';

	/// en-GB: 'Clear all'
	String get clear => 'Clear all';

	/// en-GB: 'Remove search'
	String get remove => 'Remove search';
}

// Path: search.results
class Translations$search$results$en_GB {
	Translations$search$results$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'No songs found'
	String get empty => 'No songs found';

	/// en-GB: 'Try a different title or artist.'
	String get tryDifferent => 'Try a different title or artist.';
}

// Path: library.savedSongs
class Translations$library$savedSongs$en_GB {
	Translations$library$savedSongs$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Saved songs'
	String get title => 'Saved songs';

	/// en-GB: 'Tap the bookmark on a song to save it here.'
	String get empty => 'Tap the bookmark on a song to save it here.';
}

// Path: library.savedLines
class Translations$library$savedLines$en_GB {
	Translations$library$savedLines$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Saved lines'
	String get title => 'Saved lines';

	/// en-GB: 'Select a few lines, then tap the bookmark with a plus sign.'
	String get empty => 'Select a few lines, then tap the bookmark with a plus sign.';

	/// en-GB: 'Remove saved lines'
	String get remove => 'Remove saved lines';
}

// Path: lyrics.selection
class Translations$lyrics$selection$en_GB {
	Translations$lyrics$selection$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Tap lines to select them.'
	String get hint => 'Tap lines to select them.';

	/// en-GB: 'Save lines'
	String get save => 'Save lines';

	/// en-GB: 'Clear selection'
	String get clear => 'Clear selection';

	/// en-GB: 'Select up to 8 lines and 400 characters for a card.'
	String get limit => 'Select up to 8 lines and 400 characters for a card.';
}

// Path: lyrics.favourite
class Translations$lyrics$favourite$en_GB {
	Translations$lyrics$favourite$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Save song'
	String get save => 'Save song';

	/// en-GB: 'Remove saved song'
	String get remove => 'Remove saved song';
}

// Path: shareStudio.preview
class Translations$shareStudio$preview$en_GB {
	Translations$shareStudio$preview$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Live preview'
	String get title => 'Live preview';

	/// en-GB: 'Expand preview'
	String get expand => 'Expand preview';
}

// Path: shareStudio.card
class Translations$shareStudio$card$en_GB {
	Translations$shareStudio$card$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Card'
	String get title => 'Card';

	late final Translations$shareStudio$card$format$en_GB format = Translations$shareStudio$card$format$en_GB._(_root);
	late final Translations$shareStudio$card$layout$en_GB layout = Translations$shareStudio$card$layout$en_GB._(_root);
	late final Translations$shareStudio$card$palette$en_GB palette = Translations$shareStudio$card$palette$en_GB._(_root);
}

// Path: shareStudio.text
class Translations$shareStudio$text$en_GB {
	Translations$shareStudio$text$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Text'
	String get title => 'Text';

	/// en-GB: 'Text size'
	String get size => 'Text size';

	late final Translations$shareStudio$text$style$en_GB style = Translations$shareStudio$text$style$en_GB._(_root);
}

// Path: shareStudio.song
class Translations$shareStudio$song$en_GB {
	Translations$shareStudio$song$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Song details'
	String get title => 'Song details';

	/// en-GB: 'Album name'
	String get includeAlbum => 'Album name';
}

// Path: shareStudio.actions
class Translations$shareStudio$actions$en_GB {
	Translations$shareStudio$actions$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Create card'
	String get createCard => 'Create card';

	/// en-GB: 'More options'
	String get more => 'More options';

	/// en-GB: 'Save to gallery'
	String get saveImage => 'Save to gallery';

	/// en-GB: 'Copy lyrics'
	String get copyLyrics => 'Copy lyrics';

	/// en-GB: 'Share image'
	String get shareImage => 'Share image';

	/// en-GB: 'Share text'
	String get shareText => 'Share text';
}

// Path: shareStudio.feedback
class Translations$shareStudio$feedback$en_GB {
	Translations$shareStudio$feedback$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Lyrics copied.'
	String get copiedLyrics => 'Lyrics copied.';

	/// en-GB: 'Image saved to your gallery.'
	String get imageSaved => 'Image saved to your gallery.';

	/// en-GB: 'Could not save the image. Check photo permissions and try again.'
	String get imageSaveError => 'Could not save the image. Check photo permissions and try again.';

	/// en-GB: 'Could not share this card.'
	String get shareError => 'Could not share this card.';
}

// Path: settings.theme
class Translations$settings$theme$en_GB {
	Translations$settings$theme$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'App theme'
	String get title => 'App theme';

	/// en-GB: 'Follow your device or choose your own theme.'
	String get description => 'Follow your device or choose your own theme.';

	late final Translations$settings$theme$system$en_GB system = Translations$settings$theme$system$en_GB._(_root);
	late final Translations$settings$theme$light$en_GB light = Translations$settings$theme$light$en_GB._(_root);
	late final Translations$settings$theme$dark$en_GB dark = Translations$settings$theme$dark$en_GB._(_root);

	/// en-GB: 'Could not save the app theme.'
	String get saveError => 'Could not save the app theme.';
}

// Path: settings.language
class Translations$settings$language$en_GB {
	Translations$settings$language$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Language'
	String get title => 'Language';

	/// en-GB: 'App language'
	String get appTitle => 'App language';

	/// en-GB: 'Choose the app language.'
	String get description => 'Choose the app language.';

	/// en-GB: 'Current app language'
	String get current => 'Current app language';

	/// en-GB: 'Select language'
	String get select => 'Select language';

	/// en-GB: 'Could not save the app language.'
	String get saveError => 'Could not save the app language.';

	/// en-GB: 'English (UK)'
	String get name => 'English (UK)';
}

// Path: settings.cache
class Translations$settings$cache$en_GB {
	Translations$settings$cache$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Cache'
	String get title => 'Cache';

	/// en-GB: 'Manage downloaded lyrics and cached search results.'
	String get description => 'Manage downloaded lyrics and cached search results.';

	/// en-GB: 'Cached data'
	String get cachedData => 'Cached data';

	/// en-GB: 'Downloaded lyrics'
	String get lyrics => 'Downloaded lyrics';

	/// en-GB: 'Search results'
	String get searchResults => 'Search results';

	/// en-GB: 'This is temporary data that helps Aftertone load faster and work offline for content you have already opened.'
	String get explanation => 'This is temporary data that helps Aftertone load faster and work offline for content you have already opened.';

	/// en-GB: 'Your library, favourites and saved lyrics are not affected.'
	String get librarySafe => 'Your library, favourites and saved lyrics are not affected.';

	/// en-GB: 'Sizes are estimates of cached content.'
	String get sizeEstimate => 'Sizes are estimates of cached content.';

	/// en-GB: 'Clear cache?'
	String get confirmationTitle => 'Clear cache?';

	/// en-GB: 'Remove downloaded lyrics and cached search results ($size)?'
	String confirmation({required Object size}) => 'Remove downloaded lyrics and cached search results (${size})?';

	/// en-GB: 'Clear cache'
	String get clear => 'Clear cache';

	/// en-GB: 'Cache cleared.'
	String get cleared => 'Cache cleared.';

	/// en-GB: 'Could not clear the cache. Try again.'
	String get error => 'Could not clear the cache. Try again.';

	/// en-GB: 'Could not load cache usage.'
	String get loadError => 'Could not load cache usage.';
}

// Path: settings.backup
class Translations$settings$backup$en_GB {
	Translations$settings$backup$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Backup & restore'
	String get title => 'Backup & restore';

	/// en-GB: 'Keep your data safe or transfer it to another device.'
	String get description => 'Keep your data safe or transfer it to another device.';

	/// en-GB: 'Create a backup'
	String get createBackup => 'Create a backup';

	/// en-GB: 'Restore a backup'
	String get restoreBackup => 'Restore a backup';

	/// en-GB: 'Restore'
	String get importTitle => 'Restore';

	/// en-GB: 'Backup'
	String get exportTitle => 'Backup';

	/// en-GB: 'Restore your library, history and preferences from an Aftertone backup file.'
	String get importIntro => 'Restore your library, history and preferences from an Aftertone backup file.';

	/// en-GB: 'Choose a JSON backup to preview its contents before importing. Nothing is changed until you confirm.'
	String get importNote => 'Choose a JSON backup to preview its contents before importing. Nothing is changed until you confirm.';

	/// en-GB: 'Keep your data safe or move it to another device with a portable backup.'
	String get exportIntro => 'Keep your data safe or move it to another device with a portable backup.';

	/// en-GB: 'Cached lyrics and search results are not included. Backups are plain JSON files that may contain personal information. Store them somewhere safe.'
	String get exportNote => 'Cached lyrics and search results are not included. Backups are plain JSON files that may contain personal information. Store them somewhere safe.';

	/// en-GB: 'Choose what to export'
	String get chooseExport => 'Choose what to export';

	/// en-GB: 'Choose what to import'
	String get chooseImport => 'Choose what to import';

	/// en-GB: 'Favourite songs'
	String get favourites => 'Favourite songs';

	/// en-GB: 'Saved lyric excerpts'
	String get lines => 'Saved lyric excerpts';

	/// en-GB: 'Recently viewed songs'
	String get recent => 'Recently viewed songs';

	/// en-GB: 'Search history'
	String get searchHistory => 'Search history';

	/// en-GB: 'App preferences'
	String get preferences => 'App preferences';

	/// en-GB: 'Theme and language'
	String get preferencesDescription => 'Theme and language';

	/// en-GB: 'Entries: $count'
	String entryCount({required Object count}) => 'Entries: ${count}';

	/// en-GB: 'Export backup'
	String get exportAction => 'Export backup';

	/// en-GB: 'Restore backup'
	String get importAction => 'Restore backup';

	/// en-GB: 'Choose backup file'
	String get chooseFile => 'Choose backup file';

	/// en-GB: 'Choose another file'
	String get changeFile => 'Choose another file';

	/// en-GB: 'Backup file'
	String get backupFile => 'Backup file';

	/// en-GB: 'Selected backup'
	String get selectedBackup => 'Selected backup';

	/// en-GB: 'JSON backup'
	String get jsonBackup => 'JSON backup';

	/// en-GB: 'Exported'
	String get exportedAtLabel => 'Exported';

	/// en-GB: 'App version'
	String get appVersionLabel => 'App version';

	/// en-GB: 'Restore method'
	String get modeTitle => 'Restore method';

	/// en-GB: 'Merge'
	String get merge => 'Merge';

	/// en-GB: 'Replace'
	String get replace => 'Replace';

	/// en-GB: 'Keep existing entries and add missing ones without duplicates.'
	String get mergeDescription => 'Keep existing entries and add missing ones without duplicates.';

	/// en-GB: 'Replace existing entries in the selected categories with the backup contents.'
	String get replaceDescription => 'Replace existing entries in the selected categories with the backup contents.';

	/// en-GB: 'Replacing data removes existing entries that are not in the backup for the selected categories.'
	String get replaceWarning => 'Replacing data removes existing entries that are not in the backup for the selected categories.';

	/// en-GB: 'Recently viewed songs and search history each keep up to 20 entries. Merge gives priority to existing entries.'
	String get historyLimit => 'Recently viewed songs and search history each keep up to 20 entries. Merge gives priority to existing entries.';

	/// en-GB: 'Selected app preferences overwrite the current theme and language in either restore mode.'
	String get preferencesNote => 'Selected app preferences overwrite the current theme and language in either restore mode.';

	/// en-GB: 'Categories you do not select will stay unchanged.'
	String get unselectedSafe => 'Categories you do not select will stay unchanged.';

	/// en-GB: 'Replace selected data?'
	String get replaceTitle => 'Replace selected data?';

	/// en-GB: 'Existing entries in the selected categories that are not in the backup will be removed. An empty category in the backup will clear that category.'
	String get replaceConfirmation => 'Existing entries in the selected categories that are not in the backup will be removed. An empty category in the backup will clear that category.';

	/// en-GB: 'Replace and import'
	String get replaceAction => 'Replace and import';

	/// en-GB: 'Backup exported.'
	String get exported => 'Backup exported.';

	/// en-GB: 'Backup imported.'
	String get imported => 'Backup imported.';

	/// en-GB: 'Could not export the backup. Try again.'
	String get exportError => 'Could not export the backup. Try again.';

	/// en-GB: 'Could not read the backup file. Try again.'
	String get readError => 'Could not read the backup file. Try again.';

	/// en-GB: 'This is not a valid or supported Aftertone backup (maximum 16 MiB).'
	String get invalidFile => 'This is not a valid or supported Aftertone backup (maximum 16 MiB).';

	/// en-GB: 'Could not import the backup. No library or history changes were saved.'
	String get importError => 'Could not import the backup. No library or history changes were saved.';

	/// en-GB: 'The selected library and history changes were saved, but some app preferences could not be restored. Try importing the preferences again.'
	String get preferencesError => 'The selected library and history changes were saved, but some app preferences could not be restored. Try importing the preferences again.';
}

// Path: settings.about
class Translations$settings$about$en_GB {
	Translations$settings$about$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'About'
	String get title => 'About';

	/// en-GB: 'Version, information and licenses'
	String get subtitle => 'Version, information and licenses';

	/// en-GB: 'Discover lyrics, save favourite songs and create cards to share.'
	String get description => 'Discover lyrics, save favourite songs and create cards to share.';

	/// en-GB: 'Lyrics source'
	String get lyricsSource => 'Lyrics source';

	/// en-GB: 'Not available'
	String get notAvailable => 'Not available';

	/// en-GB: 'Version'
	String get version => 'Version';

	/// en-GB: 'Build number'
	String get buildNumber => 'Build number';

	/// en-GB: 'Legal information'
	String get legal => 'Legal information';

	late final Translations$settings$about$licenses$en_GB licenses = Translations$settings$about$licenses$en_GB._(_root);
}

// Path: shareStudio.card.format
class Translations$shareStudio$card$format$en_GB {
	Translations$shareStudio$card$format$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Format'
	String get title => 'Format';

	/// en-GB: 'Square'
	String get square => 'Square';

	/// en-GB: 'Portrait'
	String get portrait => 'Portrait';

	/// en-GB: 'Story'
	String get story => 'Story';
}

// Path: shareStudio.card.layout
class Translations$shareStudio$card$layout$en_GB {
	Translations$shareStudio$card$layout$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Layout'
	String get title => 'Layout';

	/// en-GB: 'Classic'
	String get classic => 'Classic';

	/// en-GB: 'Still'
	String get still => 'Still';

	/// en-GB: 'Offset'
	String get offset => 'Offset';

	/// en-GB: 'Highlight'
	String get highlight => 'Highlight';

	/// en-GB: 'Poster'
	String get poster => 'Poster';

	/// en-GB: 'Split'
	String get split => 'Split';

	/// en-GB: 'Margin'
	String get margin => 'Margin';

	/// en-GB: 'Statement'
	String get statement => 'Statement';
}

// Path: shareStudio.card.palette
class Translations$shareStudio$card$palette$en_GB {
	Translations$shareStudio$card$palette$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Colours'
	String get title => 'Colours';

	/// en-GB: 'Ink'
	String get ink => 'Ink';

	/// en-GB: 'Violet'
	String get violet => 'Violet';

	/// en-GB: 'Sand'
	String get sand => 'Sand';

	/// en-GB: 'Tide'
	String get tide => 'Tide';

	/// en-GB: 'Rose'
	String get rose => 'Rose';

	/// en-GB: 'Slate'
	String get slate => 'Slate';

	/// en-GB: 'Moss'
	String get moss => 'Moss';

	/// en-GB: 'Amber'
	String get amber => 'Amber';

	/// en-GB: 'Obsidian'
	String get obsidian => 'Obsidian';

	/// en-GB: 'Porcelain'
	String get porcelain => 'Porcelain';
}

// Path: shareStudio.text.style
class Translations$shareStudio$text$style$en_GB {
	Translations$shareStudio$text$style$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Text style'
	String get title => 'Text style';

	/// en-GB: 'Bold'
	String get bold => 'Bold';

	/// en-GB: 'Italic'
	String get italic => 'Italic';

	/// en-GB: 'Underline'
	String get underline => 'Underline';

	/// en-GB: 'Strikethrough'
	String get strikethrough => 'Strikethrough';
}

// Path: settings.theme.system
class Translations$settings$theme$system$en_GB {
	Translations$settings$theme$system$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'System'
	String get title => 'System';

	/// en-GB: 'Matches your device appearance.'
	String get description => 'Matches your device appearance.';
}

// Path: settings.theme.light
class Translations$settings$theme$light$en_GB {
	Translations$settings$theme$light$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Light'
	String get title => 'Light';

	/// en-GB: 'Bright surfaces and dark text.'
	String get description => 'Bright surfaces and dark text.';
}

// Path: settings.theme.dark
class Translations$settings$theme$dark$en_GB {
	Translations$settings$theme$dark$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Dark'
	String get title => 'Dark';

	/// en-GB: 'Dark surfaces and light text.'
	String get description => 'Dark surfaces and light text.';
}

// Path: settings.about.licenses
class Translations$settings$about$licenses$en_GB {
	Translations$settings$about$licenses$en_GB._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en-GB: 'Open source licenses'
	String get title => 'Open source licenses';

	/// en-GB: 'View licenses for the libraries used'
	String get subtitle => 'View licenses for the libraries used';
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
			'common.tagline' => 'Find your words in music.',
			'common.saveError' => 'Could not save your changes.',
			'common.loadError' => 'Could not load content. Try again.',
			'home.title' => 'Home',
			'home.intro' => 'Discover lyrics, save the songs that stay with you and share the lines that matter.',
			'home.recent.title' => 'Recently viewed',
			'home.recent.empty' => 'Songs you open will appear here.',
			'search.title' => 'Search',
			'search.history.title' => 'Recently searched',
			'search.history.clear' => 'Clear all',
			'search.history.remove' => 'Remove search',
			'search.hint' => 'Song, artist or album',
			'search.prompt' => 'Find a song to read its lyrics.',
			'search.results.empty' => 'No songs found',
			'search.results.tryDifferent' => 'Try a different title or artist.',
			'library.title' => 'Library',
			'library.savedSongs.title' => 'Saved songs',
			'library.savedSongs.empty' => 'Tap the bookmark on a song to save it here.',
			'library.savedLines.title' => 'Saved lines',
			'library.savedLines.empty' => 'Select a few lines, then tap the bookmark with a plus sign.',
			'library.savedLines.remove' => 'Remove saved lines',
			'library.savedMessage' => 'Saved to your library.',
			'lyrics.networkError' => 'Could not reach the lyrics service. Check your internet connection and try again.',
			'lyrics.timeoutError' => 'The request timed out. Try again in a moment.',
			'lyrics.serviceError' => 'The lyrics service is temporarily unavailable. Try again later.',
			'lyrics.rateLimitError' => 'Too many requests. Wait a moment before trying again.',
			'lyrics.secureConnectionError' => 'Could not establish a secure connection to the lyrics service.',
			'lyrics.unavailable' => 'Lyrics unavailable',
			'lyrics.instrumental' => 'This track is instrumental.',
			'lyrics.selection.hint' => 'Tap lines to select them.',
			'lyrics.selection.save' => 'Save lines',
			'lyrics.selection.clear' => 'Clear selection',
			'lyrics.selection.limit' => 'Select up to 8 lines and 400 characters for a card.',
			'lyrics.favourite.save' => 'Save song',
			'lyrics.favourite.remove' => 'Remove saved song',
			'lyrics.missingSong' => 'Song not found',
			'shareStudio.title' => 'Share studio',
			'shareStudio.preview.title' => 'Live preview',
			'shareStudio.preview.expand' => 'Expand preview',
			'shareStudio.card.title' => 'Card',
			'shareStudio.card.format.title' => 'Format',
			'shareStudio.card.format.square' => 'Square',
			'shareStudio.card.format.portrait' => 'Portrait',
			'shareStudio.card.format.story' => 'Story',
			'shareStudio.card.layout.title' => 'Layout',
			'shareStudio.card.layout.classic' => 'Classic',
			'shareStudio.card.layout.still' => 'Still',
			'shareStudio.card.layout.offset' => 'Offset',
			'shareStudio.card.layout.highlight' => 'Highlight',
			'shareStudio.card.layout.poster' => 'Poster',
			'shareStudio.card.layout.split' => 'Split',
			'shareStudio.card.layout.margin' => 'Margin',
			'shareStudio.card.layout.statement' => 'Statement',
			'shareStudio.card.palette.title' => 'Colours',
			'shareStudio.card.palette.ink' => 'Ink',
			'shareStudio.card.palette.violet' => 'Violet',
			'shareStudio.card.palette.sand' => 'Sand',
			'shareStudio.card.palette.tide' => 'Tide',
			'shareStudio.card.palette.rose' => 'Rose',
			'shareStudio.card.palette.slate' => 'Slate',
			'shareStudio.card.palette.moss' => 'Moss',
			'shareStudio.card.palette.amber' => 'Amber',
			'shareStudio.card.palette.obsidian' => 'Obsidian',
			'shareStudio.card.palette.porcelain' => 'Porcelain',
			'shareStudio.text.title' => 'Text',
			'shareStudio.text.size' => 'Text size',
			'shareStudio.text.style.title' => 'Text style',
			'shareStudio.text.style.bold' => 'Bold',
			'shareStudio.text.style.italic' => 'Italic',
			'shareStudio.text.style.underline' => 'Underline',
			'shareStudio.text.style.strikethrough' => 'Strikethrough',
			'shareStudio.song.title' => 'Song details',
			'shareStudio.song.includeAlbum' => 'Album name',
			'shareStudio.actions.createCard' => 'Create card',
			'shareStudio.actions.more' => 'More options',
			'shareStudio.actions.saveImage' => 'Save to gallery',
			'shareStudio.actions.copyLyrics' => 'Copy lyrics',
			'shareStudio.actions.shareImage' => 'Share image',
			'shareStudio.actions.shareText' => 'Share text',
			'shareStudio.feedback.copiedLyrics' => 'Lyrics copied.',
			'shareStudio.feedback.imageSaved' => 'Image saved to your gallery.',
			'shareStudio.feedback.imageSaveError' => 'Could not save the image. Check photo permissions and try again.',
			'shareStudio.feedback.shareError' => 'Could not share this card.',
			'settings.title' => 'Settings',
			'settings.subtitle' => 'Customize the app and manage your data.',
			'settings.customization' => 'Customization',
			'settings.data' => 'Data and storage',
			'settings.information' => 'Information',
			'settings.appearance' => 'Appearance',
			'settings.theme.title' => 'App theme',
			'settings.theme.description' => 'Follow your device or choose your own theme.',
			'settings.theme.system.title' => 'System',
			'settings.theme.system.description' => 'Matches your device appearance.',
			'settings.theme.light.title' => 'Light',
			'settings.theme.light.description' => 'Bright surfaces and dark text.',
			'settings.theme.dark.title' => 'Dark',
			'settings.theme.dark.description' => 'Dark surfaces and light text.',
			'settings.theme.saveError' => 'Could not save the app theme.',
			'settings.language.title' => 'Language',
			'settings.language.appTitle' => 'App language',
			'settings.language.description' => 'Choose the app language.',
			'settings.language.current' => 'Current app language',
			'settings.language.select' => 'Select language',
			'settings.language.saveError' => 'Could not save the app language.',
			'settings.language.name' => 'English (UK)',
			'settings.cache.title' => 'Cache',
			'settings.cache.description' => 'Manage downloaded lyrics and cached search results.',
			'settings.cache.cachedData' => 'Cached data',
			'settings.cache.lyrics' => 'Downloaded lyrics',
			'settings.cache.searchResults' => 'Search results',
			'settings.cache.explanation' => 'This is temporary data that helps Aftertone load faster and work offline for content you have already opened.',
			'settings.cache.librarySafe' => 'Your library, favourites and saved lyrics are not affected.',
			'settings.cache.sizeEstimate' => 'Sizes are estimates of cached content.',
			'settings.cache.confirmationTitle' => 'Clear cache?',
			'settings.cache.confirmation' => ({required Object size}) => 'Remove downloaded lyrics and cached search results (${size})?',
			'settings.cache.clear' => 'Clear cache',
			'settings.cache.cleared' => 'Cache cleared.',
			'settings.cache.error' => 'Could not clear the cache. Try again.',
			'settings.cache.loadError' => 'Could not load cache usage.',
			'settings.backup.title' => 'Backup & restore',
			'settings.backup.description' => 'Keep your data safe or transfer it to another device.',
			'settings.backup.createBackup' => 'Create a backup',
			'settings.backup.restoreBackup' => 'Restore a backup',
			'settings.backup.importTitle' => 'Restore',
			'settings.backup.exportTitle' => 'Backup',
			'settings.backup.importIntro' => 'Restore your library, history and preferences from an Aftertone backup file.',
			'settings.backup.importNote' => 'Choose a JSON backup to preview its contents before importing. Nothing is changed until you confirm.',
			'settings.backup.exportIntro' => 'Keep your data safe or move it to another device with a portable backup.',
			'settings.backup.exportNote' => 'Cached lyrics and search results are not included. Backups are plain JSON files that may contain personal information. Store them somewhere safe.',
			'settings.backup.chooseExport' => 'Choose what to export',
			'settings.backup.chooseImport' => 'Choose what to import',
			'settings.backup.favourites' => 'Favourite songs',
			'settings.backup.lines' => 'Saved lyric excerpts',
			'settings.backup.recent' => 'Recently viewed songs',
			'settings.backup.searchHistory' => 'Search history',
			'settings.backup.preferences' => 'App preferences',
			'settings.backup.preferencesDescription' => 'Theme and language',
			'settings.backup.entryCount' => ({required Object count}) => 'Entries: ${count}',
			'settings.backup.exportAction' => 'Export backup',
			'settings.backup.importAction' => 'Restore backup',
			'settings.backup.chooseFile' => 'Choose backup file',
			'settings.backup.changeFile' => 'Choose another file',
			'settings.backup.backupFile' => 'Backup file',
			'settings.backup.selectedBackup' => 'Selected backup',
			'settings.backup.jsonBackup' => 'JSON backup',
			'settings.backup.exportedAtLabel' => 'Exported',
			'settings.backup.appVersionLabel' => 'App version',
			'settings.backup.modeTitle' => 'Restore method',
			'settings.backup.merge' => 'Merge',
			'settings.backup.replace' => 'Replace',
			'settings.backup.mergeDescription' => 'Keep existing entries and add missing ones without duplicates.',
			'settings.backup.replaceDescription' => 'Replace existing entries in the selected categories with the backup contents.',
			'settings.backup.replaceWarning' => 'Replacing data removes existing entries that are not in the backup for the selected categories.',
			'settings.backup.historyLimit' => 'Recently viewed songs and search history each keep up to 20 entries. Merge gives priority to existing entries.',
			'settings.backup.preferencesNote' => 'Selected app preferences overwrite the current theme and language in either restore mode.',
			'settings.backup.unselectedSafe' => 'Categories you do not select will stay unchanged.',
			'settings.backup.replaceTitle' => 'Replace selected data?',
			'settings.backup.replaceConfirmation' => 'Existing entries in the selected categories that are not in the backup will be removed. An empty category in the backup will clear that category.',
			'settings.backup.replaceAction' => 'Replace and import',
			'settings.backup.exported' => 'Backup exported.',
			'settings.backup.imported' => 'Backup imported.',
			'settings.backup.exportError' => 'Could not export the backup. Try again.',
			'settings.backup.readError' => 'Could not read the backup file. Try again.',
			'settings.backup.invalidFile' => 'This is not a valid or supported Aftertone backup (maximum 16 MiB).',
			'settings.backup.importError' => 'Could not import the backup. No library or history changes were saved.',
			'settings.backup.preferencesError' => 'The selected library and history changes were saved, but some app preferences could not be restored. Try importing the preferences again.',
			'settings.about.title' => 'About',
			'settings.about.subtitle' => 'Version, information and licenses',
			'settings.about.description' => 'Discover lyrics, save favourite songs and create cards to share.',
			'settings.about.lyricsSource' => 'Lyrics source',
			'settings.about.notAvailable' => 'Not available',
			'settings.about.version' => 'Version',
			'settings.about.buildNumber' => 'Build number',
			'settings.about.legal' => 'Legal information',
			'settings.about.licenses.title' => 'Open source licenses',
			'settings.about.licenses.subtitle' => 'View licenses for the libraries used',
			'updates.check' => 'Check for updates',
			'updates.checkCooldown' => ({required Object seconds}) => 'Check for updates (${seconds} s)',
			'updates.checkDescription' => 'Look for a newer version of Aftertone.',
			'updates.checking' => 'Checking for updates...',
			'updates.available' => 'Update available',
			'updates.upToDate' => 'You are using the latest version of Aftertone.',
			'updates.checkError' => 'Could not check for updates. Check your connection and try again.',
			'updates.whatsNew' => 'What\'s new',
			'updates.viewRelease' => 'View release',
			'updates.notNow' => 'Not now',
			'updates.skipVersion' => 'Skip this version',
			'updates.download' => 'Download update',
			'updates.openError' => 'Could not open the release link. Try again.',
			'updates.androidInstructions' => 'Download the APK and install it over the existing app to keep your library.',
			'updates.iosInstructions' => 'Download the unsigned IPA and import it into SideStore without uninstalling Aftertone.',
			_ => null,
		};
	}
}
