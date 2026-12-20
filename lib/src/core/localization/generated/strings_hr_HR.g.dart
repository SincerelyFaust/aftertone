///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsHrHr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsHrHr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.hrHr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <hr-HR>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsHrHr _root = this; // ignore: unused_field

	@override 
	TranslationsHrHr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHrHr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$hr_HR common = _Translations$common$hr_HR._(_root);
	@override late final _Translations$home$hr_HR home = _Translations$home$hr_HR._(_root);
	@override late final _Translations$search$hr_HR search = _Translations$search$hr_HR._(_root);
	@override late final _Translations$library$hr_HR library = _Translations$library$hr_HR._(_root);
	@override late final _Translations$lyrics$hr_HR lyrics = _Translations$lyrics$hr_HR._(_root);
	@override late final _Translations$shareStudio$hr_HR shareStudio = _Translations$shareStudio$hr_HR._(_root);
	@override late final _Translations$settings$hr_HR settings = _Translations$settings$hr_HR._(_root);
	@override late final _Translations$updates$hr_HR updates = _Translations$updates$hr_HR._(_root);
}

// Path: common
class _Translations$common$hr_HR implements Translations$common$en_GB {
	_Translations$common$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get clearSearch => 'Očisti pretragu';
	@override String get back => 'Natrag';
	@override String get cancel => 'Odustani';
	@override String get delete => 'Obriši';
	@override String get retry => 'Pokušaj ponovno';
	@override String get error => 'Došlo je do pogreške';
	@override String get loading => 'Učitavanje...';
	@override String get loadingContent => 'Učitavanje sadržaja';
	@override String get available => 'Dostupno';
	@override String get unavailable => 'Nedostupno';
	@override String get notSpecified => 'Nije navedeno';
	@override String get noMatchingOptions => 'Nema odgovarajućih opcija';
	@override String get tagline => 'Pronađi svoje riječi u glazbi.';
	@override String get saveError => 'Spremanje nije uspjelo.';
	@override String get loadError => 'Sadržaj nije moguće učitati. Pokušaj ponovno.';
}

// Path: home
class _Translations$home$hr_HR implements Translations$home$en_GB {
	_Translations$home$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Početna';
	@override String get intro => 'Otkrij tekstove, spremi pjesme koje pamtiš i podijeli stihove koji ti znače.';
	@override late final _Translations$home$recent$hr_HR recent = _Translations$home$recent$hr_HR._(_root);
}

// Path: search
class _Translations$search$hr_HR implements Translations$search$en_GB {
	_Translations$search$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pretraga';
	@override late final _Translations$search$history$hr_HR history = _Translations$search$history$hr_HR._(_root);
	@override String get hint => 'Pjesma, izvođač ili album';
	@override String get prompt => 'Pronađi pjesmu i pročitaj stihove.';
	@override late final _Translations$search$results$hr_HR results = _Translations$search$results$hr_HR._(_root);
}

// Path: library
class _Translations$library$hr_HR implements Translations$library$en_GB {
	_Translations$library$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Biblioteka';
	@override late final _Translations$library$savedSongs$hr_HR savedSongs = _Translations$library$savedSongs$hr_HR._(_root);
	@override late final _Translations$library$savedLines$hr_HR savedLines = _Translations$library$savedLines$hr_HR._(_root);
	@override String get savedMessage => 'Spremljeno u biblioteku.';
}

// Path: lyrics
class _Translations$lyrics$hr_HR implements Translations$lyrics$en_GB {
	_Translations$lyrics$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get networkError => 'Povezivanje s uslugom za tekstove pjesama nije uspjelo. Provjeri internetsku vezu i pokušaj ponovno.';
	@override String get timeoutError => 'Zahtjev je istekao. Pokušaj ponovno za koji trenutak.';
	@override String get serviceError => 'Usluga za tekstove pjesama privremeno je nedostupna. Pokušaj ponovno kasnije.';
	@override String get rateLimitError => 'Previše zahtjeva. Pričekaj malo prije ponovnog pokušaja.';
	@override String get secureConnectionError => 'Nije moguće uspostaviti sigurnu vezu s uslugom za tekstove pjesama.';
	@override String get unavailable => 'Stihovi nisu dostupni';
	@override String get instrumental => 'Ova je pjesma instrumentalna.';
	@override late final _Translations$lyrics$selection$hr_HR selection = _Translations$lyrics$selection$hr_HR._(_root);
	@override late final _Translations$lyrics$favourite$hr_HR favourite = _Translations$lyrics$favourite$hr_HR._(_root);
	@override String get missingSong => 'Pjesma nije pronađena';
}

// Path: shareStudio
class _Translations$shareStudio$hr_HR implements Translations$shareStudio$en_GB {
	_Translations$shareStudio$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Studio za dijeljenje';
	@override late final _Translations$shareStudio$preview$hr_HR preview = _Translations$shareStudio$preview$hr_HR._(_root);
	@override late final _Translations$shareStudio$card$hr_HR card = _Translations$shareStudio$card$hr_HR._(_root);
	@override late final _Translations$shareStudio$text$hr_HR text = _Translations$shareStudio$text$hr_HR._(_root);
	@override late final _Translations$shareStudio$song$hr_HR song = _Translations$shareStudio$song$hr_HR._(_root);
	@override late final _Translations$shareStudio$actions$hr_HR actions = _Translations$shareStudio$actions$hr_HR._(_root);
	@override late final _Translations$shareStudio$feedback$hr_HR feedback = _Translations$shareStudio$feedback$hr_HR._(_root);
}

// Path: settings
class _Translations$settings$hr_HR implements Translations$settings$en_GB {
	_Translations$settings$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Postavke';
	@override String get subtitle => 'Prilagodite aplikaciju i upravljajte podacima.';
	@override String get customization => 'Prilagodba';
	@override String get data => 'Podaci i pohrana';
	@override String get information => 'Informacije';
	@override String get appearance => 'Izgled';
	@override late final _Translations$settings$theme$hr_HR theme = _Translations$settings$theme$hr_HR._(_root);
	@override late final _Translations$settings$language$hr_HR language = _Translations$settings$language$hr_HR._(_root);
	@override late final _Translations$settings$cache$hr_HR cache = _Translations$settings$cache$hr_HR._(_root);
	@override late final _Translations$settings$backup$hr_HR backup = _Translations$settings$backup$hr_HR._(_root);
	@override late final _Translations$settings$about$hr_HR about = _Translations$settings$about$hr_HR._(_root);
}

// Path: updates
class _Translations$updates$hr_HR implements Translations$updates$en_GB {
	_Translations$updates$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get check => 'Provjeri ažuriranja';
	@override String checkCooldown({required Object seconds}) => 'Provjeri ažuriranja (${seconds} s)';
	@override String get checkDescription => 'Provjeri je li dostupna novija verzija Aftertonea.';
	@override String get checking => 'Provjera ažuriranja...';
	@override String get available => 'Dostupno je ažuriranje';
	@override String get upToDate => 'Koristiš najnoviju verziju Aftertonea.';
	@override String get checkError => 'Provjera ažuriranja nije uspjela. Provjeri vezu i pokušaj ponovno.';
	@override String get whatsNew => 'Što je novo';
	@override String get viewRelease => 'Pogledaj izdanje';
	@override String get notNow => 'Ne sada';
	@override String get skipVersion => 'Preskoči ovu verziju';
	@override String get download => 'Preuzmi ažuriranje';
	@override String get openError => 'Poveznicu na izdanje nije moguće otvoriti. Pokušaj ponovno.';
	@override String get androidInstructions => 'Preuzmi APK i instaliraj ga preko postojeće aplikacije kako bi zadržao svoju biblioteku.';
	@override String get iosInstructions => 'Preuzmi nepotpisani IPA i uvezi ga u SideStore bez deinstaliranja Aftertonea.';
}

// Path: home.recent
class _Translations$home$recent$hr_HR implements Translations$home$recent$en_GB {
	_Translations$home$recent$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nedavno pregledano';
	@override String get empty => 'Pjesme koje otvoriš pojavit će se ovdje.';
}

// Path: search.history
class _Translations$search$history$hr_HR implements Translations$search$history$en_GB {
	_Translations$search$history$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nedavne pretrage';
	@override String get clear => 'Obriši sve';
	@override String get remove => 'Ukloni pretragu';
}

// Path: search.results
class _Translations$search$results$hr_HR implements Translations$search$results$en_GB {
	_Translations$search$results$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Nema rezultata';
	@override String get tryDifferent => 'Pokušaj s drugim naslovom ili izvođačem.';
}

// Path: library.savedSongs
class _Translations$library$savedSongs$hr_HR implements Translations$library$savedSongs$en_GB {
	_Translations$library$savedSongs$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spremljene pjesme';
	@override String get empty => 'Za spremanje pjesme dodirni oznaku u gornjem desnom kutu.';
}

// Path: library.savedLines
class _Translations$library$savedLines$hr_HR implements Translations$library$savedLines$en_GB {
	_Translations$library$savedLines$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spremljeni stihovi';
	@override String get empty => 'Odaberi stihove pa dodirni oznaku sa znakom plus.';
	@override String get remove => 'Ukloni spremljene stihove';
}

// Path: lyrics.selection
class _Translations$lyrics$selection$hr_HR implements Translations$lyrics$selection$en_GB {
	_Translations$lyrics$selection$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Dodirni stihove za odabir.';
	@override String get save => 'Spremi stihove';
	@override String get clear => 'Očisti odabir';
	@override String get limit => 'Odaberi do 8 stihova i 400 znakova za karticu.';
}

// Path: lyrics.favourite
class _Translations$lyrics$favourite$hr_HR implements Translations$lyrics$favourite$en_GB {
	_Translations$lyrics$favourite$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get save => 'Spremi pjesmu';
	@override String get remove => 'Ukloni spremljenu pjesmu';
}

// Path: shareStudio.preview
class _Translations$shareStudio$preview$hr_HR implements Translations$shareStudio$preview$en_GB {
	_Translations$shareStudio$preview$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pretpregled';
	@override String get expand => 'Povećaj pretpregled';
}

// Path: shareStudio.card
class _Translations$shareStudio$card$hr_HR implements Translations$shareStudio$card$en_GB {
	_Translations$shareStudio$card$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartica';
	@override late final _Translations$shareStudio$card$format$hr_HR format = _Translations$shareStudio$card$format$hr_HR._(_root);
	@override late final _Translations$shareStudio$card$layout$hr_HR layout = _Translations$shareStudio$card$layout$hr_HR._(_root);
	@override late final _Translations$shareStudio$card$palette$hr_HR palette = _Translations$shareStudio$card$palette$hr_HR._(_root);
}

// Path: shareStudio.text
class _Translations$shareStudio$text$hr_HR implements Translations$shareStudio$text$en_GB {
	_Translations$shareStudio$text$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tekst';
	@override String get size => 'Veličina teksta';
	@override late final _Translations$shareStudio$text$style$hr_HR style = _Translations$shareStudio$text$style$hr_HR._(_root);
}

// Path: shareStudio.song
class _Translations$shareStudio$song$hr_HR implements Translations$shareStudio$song$en_GB {
	_Translations$shareStudio$song$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Podaci o pjesmi';
	@override String get includeAlbum => 'Naziv albuma';
}

// Path: shareStudio.actions
class _Translations$shareStudio$actions$hr_HR implements Translations$shareStudio$actions$en_GB {
	_Translations$shareStudio$actions$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get createCard => 'Izradi karticu';
	@override String get more => 'Više opcija';
	@override String get saveImage => 'Spremi u galeriju';
	@override String get copyLyrics => 'Kopiraj stihove';
	@override String get shareImage => 'Podijeli sliku';
	@override String get shareText => 'Podijeli tekst';
}

// Path: shareStudio.feedback
class _Translations$shareStudio$feedback$hr_HR implements Translations$shareStudio$feedback$en_GB {
	_Translations$shareStudio$feedback$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get copiedLyrics => 'Stihovi su kopirani.';
	@override String get imageSaved => 'Slika je spremljena u galeriju.';
	@override String get imageSaveError => 'Slika nije spremljena. Provjeri dozvole za fotografije i pokušaj ponovno.';
	@override String get shareError => 'Dijeljenje nije uspjelo.';
}

// Path: settings.theme
class _Translations$settings$theme$hr_HR implements Translations$settings$theme$en_GB {
	_Translations$settings$theme$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tema aplikacije';
	@override String get description => 'Prati uređaj ili odaberi svoju temu.';
	@override late final _Translations$settings$theme$system$hr_HR system = _Translations$settings$theme$system$hr_HR._(_root);
	@override late final _Translations$settings$theme$light$hr_HR light = _Translations$settings$theme$light$hr_HR._(_root);
	@override late final _Translations$settings$theme$dark$hr_HR dark = _Translations$settings$theme$dark$hr_HR._(_root);
	@override String get saveError => 'Izgled aplikacije nije moguće spremiti.';
}

// Path: settings.language
class _Translations$settings$language$hr_HR implements Translations$settings$language$en_GB {
	_Translations$settings$language$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jezik';
	@override String get appTitle => 'Jezik aplikacije';
	@override String get description => 'Odaberite jezik aplikacije.';
	@override String get current => 'Trenutačni jezik aplikacije';
	@override String get select => 'Odaberi jezik';
	@override String get saveError => 'Jezik aplikacije nije moguće spremiti.';
	@override String get name => 'Hrvatski';
}

// Path: settings.cache
class _Translations$settings$cache$hr_HR implements Translations$settings$cache$en_GB {
	_Translations$settings$cache$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Predmemorija';
	@override String get description => 'Upravljaj preuzetim stihovima i predmemoriranim rezultatima pretrage.';
	@override String get cachedData => 'Predmemorirani podaci';
	@override String get lyrics => 'Preuzeti stihovi';
	@override String get searchResults => 'Rezultati pretrage';
	@override String get explanation => 'Ovo su privremeni podaci koji omogućuju brže učitavanje i pristup već otvorenom sadržaju bez internetske veze.';
	@override String get librarySafe => 'Tvoja biblioteka, omiljene pjesme i spremljeni stihovi ostat će sačuvani.';
	@override String get sizeEstimate => 'Prikazane veličine procjene su predmemoriranog sadržaja.';
	@override String get confirmationTitle => 'Očistiti predmemoriju?';
	@override String confirmation({required Object size}) => 'Ukloniti preuzete stihove i predmemorirane rezultate pretrage (${size})?';
	@override String get clear => 'Očisti predmemoriju';
	@override String get cleared => 'Predmemorija je očišćena.';
	@override String get error => 'Predmemoriju nije moguće očistiti. Pokušaj ponovno.';
	@override String get loadError => 'Nije moguće učitati veličinu predmemorije.';
}

// Path: settings.backup
class _Translations$settings$backup$hr_HR implements Translations$settings$backup$en_GB {
	_Translations$settings$backup$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sigurnosna kopija i vraćanje';
	@override String get description => 'Sačuvaj svoje podatke ili ih prenesi na drugi uređaj.';
	@override String get createBackup => 'Izradi sigurnosnu kopiju';
	@override String get restoreBackup => 'Vrati sigurnosnu kopiju';
	@override String get importTitle => 'Vraćanje';
	@override String get exportTitle => 'Kopija';
	@override String get importIntro => 'Vrati biblioteku, povijest i postavke iz sigurnosne kopije Aftertonea.';
	@override String get importNote => 'Odaberi JSON sigurnosnu kopiju za pregled sadržaja prije uvoza. Ništa se neće promijeniti dok ne potvrdiš uvoz.';
	@override String get exportIntro => 'Sačuvaj svoje podatke ili ih prenesi na drugi uređaj pomoću prenosive sigurnosne kopije.';
	@override String get exportNote => 'Predmemorirani stihovi i rezultati pretrage nisu uključeni. Sigurnosne kopije obične su JSON datoteke koje mogu sadržavati osobne podatke. Čuvaj ih na sigurnom mjestu.';
	@override String get chooseExport => 'Odaberi podatke za izvoz';
	@override String get chooseImport => 'Odaberi podatke za uvoz';
	@override String get favourites => 'Omiljene pjesme';
	@override String get lines => 'Spremljeni stihovi';
	@override String get recent => 'Nedavno pregledane pjesme';
	@override String get searchHistory => 'Povijest pretrage';
	@override String get preferences => 'Postavke aplikacije';
	@override String get preferencesDescription => 'Tema i jezik';
	@override String entryCount({required Object count}) => 'Stavke: ${count}';
	@override String get exportAction => 'Izvezi sigurnosnu kopiju';
	@override String get importAction => 'Vrati sigurnosnu kopiju';
	@override String get chooseFile => 'Odaberi sigurnosnu kopiju';
	@override String get changeFile => 'Odaberi drugu datoteku';
	@override String get backupFile => 'Sigurnosna kopija';
	@override String get selectedBackup => 'Odabrana sigurnosna kopija';
	@override String get jsonBackup => 'JSON sigurnosna kopija';
	@override String get exportedAtLabel => 'Izvezeno';
	@override String get appVersionLabel => 'Verzija aplikacije';
	@override String get modeTitle => 'Način vraćanja podataka';
	@override String get merge => 'Spoji';
	@override String get replace => 'Zamijeni';
	@override String get mergeDescription => 'Zadrži postojeće stavke i dodaj one koje nedostaju bez duplikata.';
	@override String get replaceDescription => 'Zamijeni postojeće stavke u odabranim kategorijama sadržajem sigurnosne kopije.';
	@override String get replaceWarning => 'Zamjenom podataka uklanjaju se postojeće stavke u odabranim kategorijama kojih nema u sigurnosnoj kopiji.';
	@override String get historyLimit => 'Nedavno pregledane pjesme i povijest pretrage zadržavaju najviše 20 stavki svaka. Pri spajanju prednost imaju postojeće stavke.';
	@override String get preferencesNote => 'Odabrane postavke aplikacije zamjenjuju trenutačnu temu i jezik u oba načina uvoza.';
	@override String get unselectedSafe => 'Kategorije koje ne odabereš ostat će nepromijenjene.';
	@override String get replaceTitle => 'Zamijeniti odabrane podatke?';
	@override String get replaceConfirmation => 'Postojeće stavke u odabranim kategorijama koje nisu u sigurnosnoj kopiji bit će uklonjene. Prazna kategorija u kopiji obrisat će sadržaj te kategorije.';
	@override String get replaceAction => 'Zamijeni i uvezi';
	@override String get exported => 'Sigurnosna kopija je izvezena.';
	@override String get imported => 'Sigurnosna kopija je uvezena.';
	@override String get exportError => 'Sigurnosnu kopiju nije moguće izvesti. Pokušaj ponovno.';
	@override String get readError => 'Sigurnosnu kopiju nije moguće pročitati. Pokušaj ponovno.';
	@override String get invalidFile => 'Ovo nije valjana ili podržana sigurnosna kopija Aftertonea (najviše 16 MiB).';
	@override String get importError => 'Sigurnosnu kopiju nije moguće uvesti. Promjene biblioteke i povijesti nisu spremljene.';
	@override String get preferencesError => 'Odabrane promjene biblioteke i povijesti su spremljene, ali neke postavke aplikacije nije moguće vratiti. Pokušaj ponovno uvesti postavke.';
}

// Path: settings.about
class _Translations$settings$about$hr_HR implements Translations$settings$about$en_GB {
	_Translations$settings$about$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'O aplikaciji';
	@override String get subtitle => 'Verzija, informacije i licence';
	@override String get description => 'Otkrij stihove, spremi omiljene pjesme i izradi kartice za dijeljenje.';
	@override String get lyricsSource => 'Izvor stihova';
	@override String get notAvailable => 'Nije dostupno';
	@override String get version => 'Verzija';
	@override String get buildNumber => 'Broj izdanja';
	@override String get legal => 'Pravne informacije';
	@override late final _Translations$settings$about$licenses$hr_HR licenses = _Translations$settings$about$licenses$hr_HR._(_root);
}

// Path: shareStudio.card.format
class _Translations$shareStudio$card$format$hr_HR implements Translations$shareStudio$card$format$en_GB {
	_Translations$shareStudio$card$format$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Format';
	@override String get square => 'Kvadrat';
	@override String get portrait => 'Okomito';
	@override String get story => 'Priča';
}

// Path: shareStudio.card.layout
class _Translations$shareStudio$card$layout$hr_HR implements Translations$shareStudio$card$layout$en_GB {
	_Translations$shareStudio$card$layout$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Raspored';
	@override String get classic => 'Klasični';
	@override String get still => 'Mirni';
	@override String get offset => 'Asimetrični';
	@override String get highlight => 'Istaknuti';
	@override String get poster => 'Plakat';
	@override String get split => 'Podijeljeni';
	@override String get margin => 'Margina';
	@override String get statement => 'Izjava';
}

// Path: shareStudio.card.palette
class _Translations$shareStudio$card$palette$hr_HR implements Translations$shareStudio$card$palette$en_GB {
	_Translations$shareStudio$card$palette$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Boje';
	@override String get ink => 'Tinta';
	@override String get violet => 'Ljubičasta';
	@override String get sand => 'Pijesak';
	@override String get tide => 'Plima';
	@override String get rose => 'Ružičasta';
	@override String get slate => 'Škriljevac';
	@override String get moss => 'Mahovina';
	@override String get amber => 'Jantar';
	@override String get obsidian => 'Opsidijan';
	@override String get porcelain => 'Porculan';
}

// Path: shareStudio.text.style
class _Translations$shareStudio$text$style$hr_HR implements Translations$shareStudio$text$style$en_GB {
	_Translations$shareStudio$text$style$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stil teksta';
	@override String get bold => 'Podebljano';
	@override String get italic => 'Kurziv';
	@override String get underline => 'Podcrtano';
	@override String get strikethrough => 'Precrtano';
}

// Path: settings.theme.system
class _Translations$settings$theme$system$hr_HR implements Translations$settings$theme$system$en_GB {
	_Translations$settings$theme$system$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sustav';
	@override String get description => 'Prati izgled vašeg uređaja.';
}

// Path: settings.theme.light
class _Translations$settings$theme$light$hr_HR implements Translations$settings$theme$light$en_GB {
	_Translations$settings$theme$light$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Svijetla';
	@override String get description => 'Svijetle površine i taman tekst.';
}

// Path: settings.theme.dark
class _Translations$settings$theme$dark$hr_HR implements Translations$settings$theme$dark$en_GB {
	_Translations$settings$theme$dark$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tamna';
	@override String get description => 'Tamne površine i svijetao tekst.';
}

// Path: settings.about.licenses
class _Translations$settings$about$licenses$hr_HR implements Translations$settings$about$licenses$en_GB {
	_Translations$settings$about$licenses$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Licence otvorenog koda';
	@override String get subtitle => 'Pregled licenci korištenih biblioteka';
}

/// The flat map containing all translations for locale <hr-HR>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsHrHr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.clearSearch' => 'Očisti pretragu',
			'common.back' => 'Natrag',
			'common.cancel' => 'Odustani',
			'common.delete' => 'Obriši',
			'common.retry' => 'Pokušaj ponovno',
			'common.error' => 'Došlo je do pogreške',
			'common.loading' => 'Učitavanje...',
			'common.loadingContent' => 'Učitavanje sadržaja',
			'common.available' => 'Dostupno',
			'common.unavailable' => 'Nedostupno',
			'common.notSpecified' => 'Nije navedeno',
			'common.noMatchingOptions' => 'Nema odgovarajućih opcija',
			'common.tagline' => 'Pronađi svoje riječi u glazbi.',
			'common.saveError' => 'Spremanje nije uspjelo.',
			'common.loadError' => 'Sadržaj nije moguće učitati. Pokušaj ponovno.',
			'home.title' => 'Početna',
			'home.intro' => 'Otkrij tekstove, spremi pjesme koje pamtiš i podijeli stihove koji ti znače.',
			'home.recent.title' => 'Nedavno pregledano',
			'home.recent.empty' => 'Pjesme koje otvoriš pojavit će se ovdje.',
			'search.title' => 'Pretraga',
			'search.history.title' => 'Nedavne pretrage',
			'search.history.clear' => 'Obriši sve',
			'search.history.remove' => 'Ukloni pretragu',
			'search.hint' => 'Pjesma, izvođač ili album',
			'search.prompt' => 'Pronađi pjesmu i pročitaj stihove.',
			'search.results.empty' => 'Nema rezultata',
			'search.results.tryDifferent' => 'Pokušaj s drugim naslovom ili izvođačem.',
			'library.title' => 'Biblioteka',
			'library.savedSongs.title' => 'Spremljene pjesme',
			'library.savedSongs.empty' => 'Za spremanje pjesme dodirni oznaku u gornjem desnom kutu.',
			'library.savedLines.title' => 'Spremljeni stihovi',
			'library.savedLines.empty' => 'Odaberi stihove pa dodirni oznaku sa znakom plus.',
			'library.savedLines.remove' => 'Ukloni spremljene stihove',
			'library.savedMessage' => 'Spremljeno u biblioteku.',
			'lyrics.networkError' => 'Povezivanje s uslugom za tekstove pjesama nije uspjelo. Provjeri internetsku vezu i pokušaj ponovno.',
			'lyrics.timeoutError' => 'Zahtjev je istekao. Pokušaj ponovno za koji trenutak.',
			'lyrics.serviceError' => 'Usluga za tekstove pjesama privremeno je nedostupna. Pokušaj ponovno kasnije.',
			'lyrics.rateLimitError' => 'Previše zahtjeva. Pričekaj malo prije ponovnog pokušaja.',
			'lyrics.secureConnectionError' => 'Nije moguće uspostaviti sigurnu vezu s uslugom za tekstove pjesama.',
			'lyrics.unavailable' => 'Stihovi nisu dostupni',
			'lyrics.instrumental' => 'Ova je pjesma instrumentalna.',
			'lyrics.selection.hint' => 'Dodirni stihove za odabir.',
			'lyrics.selection.save' => 'Spremi stihove',
			'lyrics.selection.clear' => 'Očisti odabir',
			'lyrics.selection.limit' => 'Odaberi do 8 stihova i 400 znakova za karticu.',
			'lyrics.favourite.save' => 'Spremi pjesmu',
			'lyrics.favourite.remove' => 'Ukloni spremljenu pjesmu',
			'lyrics.missingSong' => 'Pjesma nije pronađena',
			'shareStudio.title' => 'Studio za dijeljenje',
			'shareStudio.preview.title' => 'Pretpregled',
			'shareStudio.preview.expand' => 'Povećaj pretpregled',
			'shareStudio.card.title' => 'Kartica',
			'shareStudio.card.format.title' => 'Format',
			'shareStudio.card.format.square' => 'Kvadrat',
			'shareStudio.card.format.portrait' => 'Okomito',
			'shareStudio.card.format.story' => 'Priča',
			'shareStudio.card.layout.title' => 'Raspored',
			'shareStudio.card.layout.classic' => 'Klasični',
			'shareStudio.card.layout.still' => 'Mirni',
			'shareStudio.card.layout.offset' => 'Asimetrični',
			'shareStudio.card.layout.highlight' => 'Istaknuti',
			'shareStudio.card.layout.poster' => 'Plakat',
			'shareStudio.card.layout.split' => 'Podijeljeni',
			'shareStudio.card.layout.margin' => 'Margina',
			'shareStudio.card.layout.statement' => 'Izjava',
			'shareStudio.card.palette.title' => 'Boje',
			'shareStudio.card.palette.ink' => 'Tinta',
			'shareStudio.card.palette.violet' => 'Ljubičasta',
			'shareStudio.card.palette.sand' => 'Pijesak',
			'shareStudio.card.palette.tide' => 'Plima',
			'shareStudio.card.palette.rose' => 'Ružičasta',
			'shareStudio.card.palette.slate' => 'Škriljevac',
			'shareStudio.card.palette.moss' => 'Mahovina',
			'shareStudio.card.palette.amber' => 'Jantar',
			'shareStudio.card.palette.obsidian' => 'Opsidijan',
			'shareStudio.card.palette.porcelain' => 'Porculan',
			'shareStudio.text.title' => 'Tekst',
			'shareStudio.text.size' => 'Veličina teksta',
			'shareStudio.text.style.title' => 'Stil teksta',
			'shareStudio.text.style.bold' => 'Podebljano',
			'shareStudio.text.style.italic' => 'Kurziv',
			'shareStudio.text.style.underline' => 'Podcrtano',
			'shareStudio.text.style.strikethrough' => 'Precrtano',
			'shareStudio.song.title' => 'Podaci o pjesmi',
			'shareStudio.song.includeAlbum' => 'Naziv albuma',
			'shareStudio.actions.createCard' => 'Izradi karticu',
			'shareStudio.actions.more' => 'Više opcija',
			'shareStudio.actions.saveImage' => 'Spremi u galeriju',
			'shareStudio.actions.copyLyrics' => 'Kopiraj stihove',
			'shareStudio.actions.shareImage' => 'Podijeli sliku',
			'shareStudio.actions.shareText' => 'Podijeli tekst',
			'shareStudio.feedback.copiedLyrics' => 'Stihovi su kopirani.',
			'shareStudio.feedback.imageSaved' => 'Slika je spremljena u galeriju.',
			'shareStudio.feedback.imageSaveError' => 'Slika nije spremljena. Provjeri dozvole za fotografije i pokušaj ponovno.',
			'shareStudio.feedback.shareError' => 'Dijeljenje nije uspjelo.',
			'settings.title' => 'Postavke',
			'settings.subtitle' => 'Prilagodite aplikaciju i upravljajte podacima.',
			'settings.customization' => 'Prilagodba',
			'settings.data' => 'Podaci i pohrana',
			'settings.information' => 'Informacije',
			'settings.appearance' => 'Izgled',
			'settings.theme.title' => 'Tema aplikacije',
			'settings.theme.description' => 'Prati uređaj ili odaberi svoju temu.',
			'settings.theme.system.title' => 'Sustav',
			'settings.theme.system.description' => 'Prati izgled vašeg uređaja.',
			'settings.theme.light.title' => 'Svijetla',
			'settings.theme.light.description' => 'Svijetle površine i taman tekst.',
			'settings.theme.dark.title' => 'Tamna',
			'settings.theme.dark.description' => 'Tamne površine i svijetao tekst.',
			'settings.theme.saveError' => 'Izgled aplikacije nije moguće spremiti.',
			'settings.language.title' => 'Jezik',
			'settings.language.appTitle' => 'Jezik aplikacije',
			'settings.language.description' => 'Odaberite jezik aplikacije.',
			'settings.language.current' => 'Trenutačni jezik aplikacije',
			'settings.language.select' => 'Odaberi jezik',
			'settings.language.saveError' => 'Jezik aplikacije nije moguće spremiti.',
			'settings.language.name' => 'Hrvatski',
			'settings.cache.title' => 'Predmemorija',
			'settings.cache.description' => 'Upravljaj preuzetim stihovima i predmemoriranim rezultatima pretrage.',
			'settings.cache.cachedData' => 'Predmemorirani podaci',
			'settings.cache.lyrics' => 'Preuzeti stihovi',
			'settings.cache.searchResults' => 'Rezultati pretrage',
			'settings.cache.explanation' => 'Ovo su privremeni podaci koji omogućuju brže učitavanje i pristup već otvorenom sadržaju bez internetske veze.',
			'settings.cache.librarySafe' => 'Tvoja biblioteka, omiljene pjesme i spremljeni stihovi ostat će sačuvani.',
			'settings.cache.sizeEstimate' => 'Prikazane veličine procjene su predmemoriranog sadržaja.',
			'settings.cache.confirmationTitle' => 'Očistiti predmemoriju?',
			'settings.cache.confirmation' => ({required Object size}) => 'Ukloniti preuzete stihove i predmemorirane rezultate pretrage (${size})?',
			'settings.cache.clear' => 'Očisti predmemoriju',
			'settings.cache.cleared' => 'Predmemorija je očišćena.',
			'settings.cache.error' => 'Predmemoriju nije moguće očistiti. Pokušaj ponovno.',
			'settings.cache.loadError' => 'Nije moguće učitati veličinu predmemorije.',
			'settings.backup.title' => 'Sigurnosna kopija i vraćanje',
			'settings.backup.description' => 'Sačuvaj svoje podatke ili ih prenesi na drugi uređaj.',
			'settings.backup.createBackup' => 'Izradi sigurnosnu kopiju',
			'settings.backup.restoreBackup' => 'Vrati sigurnosnu kopiju',
			'settings.backup.importTitle' => 'Vraćanje',
			'settings.backup.exportTitle' => 'Kopija',
			'settings.backup.importIntro' => 'Vrati biblioteku, povijest i postavke iz sigurnosne kopije Aftertonea.',
			'settings.backup.importNote' => 'Odaberi JSON sigurnosnu kopiju za pregled sadržaja prije uvoza. Ništa se neće promijeniti dok ne potvrdiš uvoz.',
			'settings.backup.exportIntro' => 'Sačuvaj svoje podatke ili ih prenesi na drugi uređaj pomoću prenosive sigurnosne kopije.',
			'settings.backup.exportNote' => 'Predmemorirani stihovi i rezultati pretrage nisu uključeni. Sigurnosne kopije obične su JSON datoteke koje mogu sadržavati osobne podatke. Čuvaj ih na sigurnom mjestu.',
			'settings.backup.chooseExport' => 'Odaberi podatke za izvoz',
			'settings.backup.chooseImport' => 'Odaberi podatke za uvoz',
			'settings.backup.favourites' => 'Omiljene pjesme',
			'settings.backup.lines' => 'Spremljeni stihovi',
			'settings.backup.recent' => 'Nedavno pregledane pjesme',
			'settings.backup.searchHistory' => 'Povijest pretrage',
			'settings.backup.preferences' => 'Postavke aplikacije',
			'settings.backup.preferencesDescription' => 'Tema i jezik',
			'settings.backup.entryCount' => ({required Object count}) => 'Stavke: ${count}',
			'settings.backup.exportAction' => 'Izvezi sigurnosnu kopiju',
			'settings.backup.importAction' => 'Vrati sigurnosnu kopiju',
			'settings.backup.chooseFile' => 'Odaberi sigurnosnu kopiju',
			'settings.backup.changeFile' => 'Odaberi drugu datoteku',
			'settings.backup.backupFile' => 'Sigurnosna kopija',
			'settings.backup.selectedBackup' => 'Odabrana sigurnosna kopija',
			'settings.backup.jsonBackup' => 'JSON sigurnosna kopija',
			'settings.backup.exportedAtLabel' => 'Izvezeno',
			'settings.backup.appVersionLabel' => 'Verzija aplikacije',
			'settings.backup.modeTitle' => 'Način vraćanja podataka',
			'settings.backup.merge' => 'Spoji',
			'settings.backup.replace' => 'Zamijeni',
			'settings.backup.mergeDescription' => 'Zadrži postojeće stavke i dodaj one koje nedostaju bez duplikata.',
			'settings.backup.replaceDescription' => 'Zamijeni postojeće stavke u odabranim kategorijama sadržajem sigurnosne kopije.',
			'settings.backup.replaceWarning' => 'Zamjenom podataka uklanjaju se postojeće stavke u odabranim kategorijama kojih nema u sigurnosnoj kopiji.',
			'settings.backup.historyLimit' => 'Nedavno pregledane pjesme i povijest pretrage zadržavaju najviše 20 stavki svaka. Pri spajanju prednost imaju postojeće stavke.',
			'settings.backup.preferencesNote' => 'Odabrane postavke aplikacije zamjenjuju trenutačnu temu i jezik u oba načina uvoza.',
			'settings.backup.unselectedSafe' => 'Kategorije koje ne odabereš ostat će nepromijenjene.',
			'settings.backup.replaceTitle' => 'Zamijeniti odabrane podatke?',
			'settings.backup.replaceConfirmation' => 'Postojeće stavke u odabranim kategorijama koje nisu u sigurnosnoj kopiji bit će uklonjene. Prazna kategorija u kopiji obrisat će sadržaj te kategorije.',
			'settings.backup.replaceAction' => 'Zamijeni i uvezi',
			'settings.backup.exported' => 'Sigurnosna kopija je izvezena.',
			'settings.backup.imported' => 'Sigurnosna kopija je uvezena.',
			'settings.backup.exportError' => 'Sigurnosnu kopiju nije moguće izvesti. Pokušaj ponovno.',
			'settings.backup.readError' => 'Sigurnosnu kopiju nije moguće pročitati. Pokušaj ponovno.',
			'settings.backup.invalidFile' => 'Ovo nije valjana ili podržana sigurnosna kopija Aftertonea (najviše 16 MiB).',
			'settings.backup.importError' => 'Sigurnosnu kopiju nije moguće uvesti. Promjene biblioteke i povijesti nisu spremljene.',
			'settings.backup.preferencesError' => 'Odabrane promjene biblioteke i povijesti su spremljene, ali neke postavke aplikacije nije moguće vratiti. Pokušaj ponovno uvesti postavke.',
			'settings.about.title' => 'O aplikaciji',
			'settings.about.subtitle' => 'Verzija, informacije i licence',
			'settings.about.description' => 'Otkrij stihove, spremi omiljene pjesme i izradi kartice za dijeljenje.',
			'settings.about.lyricsSource' => 'Izvor stihova',
			'settings.about.notAvailable' => 'Nije dostupno',
			'settings.about.version' => 'Verzija',
			'settings.about.buildNumber' => 'Broj izdanja',
			'settings.about.legal' => 'Pravne informacije',
			'settings.about.licenses.title' => 'Licence otvorenog koda',
			'settings.about.licenses.subtitle' => 'Pregled licenci korištenih biblioteka',
			'updates.check' => 'Provjeri ažuriranja',
			'updates.checkCooldown' => ({required Object seconds}) => 'Provjeri ažuriranja (${seconds} s)',
			'updates.checkDescription' => 'Provjeri je li dostupna novija verzija Aftertonea.',
			'updates.checking' => 'Provjera ažuriranja...',
			'updates.available' => 'Dostupno je ažuriranje',
			'updates.upToDate' => 'Koristiš najnoviju verziju Aftertonea.',
			'updates.checkError' => 'Provjera ažuriranja nije uspjela. Provjeri vezu i pokušaj ponovno.',
			'updates.whatsNew' => 'Što je novo',
			'updates.viewRelease' => 'Pogledaj izdanje',
			'updates.notNow' => 'Ne sada',
			'updates.skipVersion' => 'Preskoči ovu verziju',
			'updates.download' => 'Preuzmi ažuriranje',
			'updates.openError' => 'Poveznicu na izdanje nije moguće otvoriti. Pokušaj ponovno.',
			'updates.androidInstructions' => 'Preuzmi APK i instaliraj ga preko postojeće aplikacije kako bi zadržao svoju biblioteku.',
			'updates.iosInstructions' => 'Preuzmi nepotpisani IPA i uvezi ga u SideStore bez deinstaliranja Aftertonea.',
			_ => null,
		};
	}
}
