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
	@override late final _Translations$settings$hr_HR settings = _Translations$settings$hr_HR._(_root);
	@override late final _Translations$lyrics$hr_HR lyrics = _Translations$lyrics$hr_HR._(_root);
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
}

// Path: settings
class _Translations$settings$hr_HR implements Translations$settings$en_GB {
	_Translations$settings$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Postavke';
	@override String get subtitle => 'Prilagodite aplikaciju i upravljajte podacima.';
	@override String get customization => 'Prilagodba';
	@override String get data => 'Podaci';
	@override String get information => 'Informacije';
	@override String get appearance => 'Izgled';
	@override String get theme => 'Tema aplikacije';
	@override String get themeDescription => 'Prati uređaj ili odaberi svoju temu.';
	@override String get system => 'Sustav';
	@override String get light => 'Svijetla';
	@override String get dark => 'Tamna';
	@override String get systemThemeDescription => 'Prati izgled vašeg uređaja.';
	@override String get lightThemeDescription => 'Svijetle površine i taman tekst.';
	@override String get darkThemeDescription => 'Tamne površine i svijetao tekst.';
	@override String get themeSaveError => 'Izgled aplikacije nije moguće spremiti.';
	@override String get language => 'Jezik';
	@override String get languageTitle => 'Jezik aplikacije';
	@override String get languageDescription => 'Odaberite jezik aplikacije.';
	@override String get currentLanguage => 'Trenutačni jezik aplikacije';
	@override String get selectLanguage => 'Odaberi jezik';
	@override String get languageSaveError => 'Jezik aplikacije nije moguće spremiti.';
	@override String get languageName => 'Hrvatski';
	@override String get about => 'O aplikaciji';
	@override String get aboutSubtitle => 'Verzija, informacije i licence';
	@override String get platforms => 'Platforme';
	@override String get platformNames => 'Android i iOS';
	@override String get notAvailable => 'Nije dostupno';
	@override String get version => 'Verzija';
	@override String get buildNumber => 'Broj izdanja';
	@override String get legal => 'Pravne informacije';
	@override String get licenses => 'Licence otvorenog koda';
	@override String get licensesSubtitle => 'Pregled licenci korištenih biblioteka';
	@override String get tagline => 'Pronađi svoje riječi u glazbi.';
	@override String get aboutDescription => 'Otkrij stihove, spremi omiljene pjesme i izradi kartice za dijeljenje.';
}

// Path: lyrics
class _Translations$lyrics$hr_HR implements Translations$lyrics$en_GB {
	_Translations$lyrics$hr_HR._(this._root);

	final TranslationsHrHr _root; // ignore: unused_field

	// Translations
	@override String get home => 'Početna';
	@override String get search => 'Pretraga';
	@override String get library => 'Biblioteka';
	@override String get headline => 'Pronađi svoje riječi u glazbi.';
	@override String get intro => 'Otkrij tekstove, spremi pjesme koje pamtiš i podijeli stihove koji ti znače.';
	@override String get recent => 'Nedavno pregledano';
	@override String get noRecent => 'Pjesme koje otvoriš pojavit će se ovdje.';
	@override String get recentSearches => 'Nedavne pretrage';
	@override String get clearSearchHistory => 'Obriši sve';
	@override String get removeSearch => 'Ukloni pretragu';
	@override String get searchHint => 'Pjesma, izvođač ili album';
	@override String get searchPrompt => 'Pronađi pjesmu i pročitaj stihove.';
	@override String get noResults => 'Nema rezultata';
	@override String get tryDifferent => 'Pokušaj s drugim naslovom ili izvođačem.';
	@override String get networkError => 'Učitavanje nije uspjelo. Provjeri vezu i pokušaj ponovno.';
	@override String get saved => 'Spremljene pjesme';
	@override String get noSaved => 'Tvoje omiljene pjesme pojavit će se ovdje.';
	@override String get savedLines => 'Spremljeni stihovi';
	@override String get noLines => 'Spremi odabrane stihove za kasnije.';
	@override String get noLyrics => 'Stihovi nisu dostupni';
	@override String get instrumental => 'Ova je pjesma instrumentalna.';
	@override String get selectHint => 'Dodirni stihove za odabir.';
	@override String get share => 'Izradi karticu';
	@override String get saveLines => 'Spremi stihove';
	@override String get savedMessage => 'Spremljeno u biblioteku.';
	@override String get saveError => 'Spremanje nije uspjelo.';
	@override String get studio => 'Studio za dijeljenje';
	@override String get studioCardSection => 'Kartica';
	@override String get studioTextSection => 'Tekst';
	@override String get studioSongSection => 'Podaci o pjesmi';
	@override String get palette => 'Boje';
	@override String get format => 'Format';
	@override String get square => 'Kvadrat';
	@override String get portrait => 'Okomito';
	@override String get story => 'Priča';
	@override String get shareOptions => 'Više opcija';
	@override String get saveImage => 'Spremi u galeriju';
	@override String get copyLyrics => 'Kopiraj stihove';
	@override String get copiedLyrics => 'Stihovi su kopirani.';
	@override String get imageSaved => 'Slika je spremljena u galeriju.';
	@override String get imageSaveError => 'Slika nije spremljena. Provjeri dozvole za fotografije i pokušaj ponovno.';
	@override String get shareImage => 'Podijeli sliku';
	@override String get shareText => 'Podijeli tekst';
	@override String get shareError => 'Dijeljenje nije uspjelo.';
	@override String get clearSelection => 'Očisti odabir';
	@override String get favourite => 'Spremi pjesmu';
	@override String get unfavourite => 'Ukloni spremljenu pjesmu';
	@override String get removeLine => 'Ukloni spremljene stihove';
	@override String get selectionLimit => 'Odaberi do 8 stihova i 400 znakova za karticu.';
	@override String get missingSong => 'Pjesma nije pronađena';
	@override String get fontSize => 'Veličina teksta';
	@override String get preview => 'Pretpregled';
	@override String get expandPreview => 'Povećaj pretpregled';
	@override String get layout => 'Raspored';
	@override String get layoutClassic => 'Klasični';
	@override String get layoutEditorial => 'Urednički';
	@override String get layoutMinimal => 'Minimalistički';
	@override String get paletteInk => 'Tinta';
	@override String get paletteViolet => 'Ljubičasta';
	@override String get paletteSand => 'Pijesak';
	@override String get paletteTide => 'Plima';
	@override String get paletteRose => 'Ružičasta';
	@override String get paletteSlate => 'Škriljevac';
	@override String get layoutFramed => 'Uokvireni';
	@override String get layoutLinerNotes => 'Omot albuma';
	@override String get paletteMoss => 'Mahovina';
	@override String get paletteAmber => 'Jantar';
	@override String get includeAlbum => 'Naziv albuma';
	@override String get textStyle => 'Stil teksta';
	@override String get bold => 'Podebljano';
	@override String get italic => 'Kurziv';
	@override String get underline => 'Podcrtano';
	@override String get strikethrough => 'Precrtano';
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
			'settings.title' => 'Postavke',
			'settings.subtitle' => 'Prilagodite aplikaciju i upravljajte podacima.',
			'settings.customization' => 'Prilagodba',
			'settings.data' => 'Podaci',
			'settings.information' => 'Informacije',
			'settings.appearance' => 'Izgled',
			'settings.theme' => 'Tema aplikacije',
			'settings.themeDescription' => 'Prati uređaj ili odaberi svoju temu.',
			'settings.system' => 'Sustav',
			'settings.light' => 'Svijetla',
			'settings.dark' => 'Tamna',
			'settings.systemThemeDescription' => 'Prati izgled vašeg uređaja.',
			'settings.lightThemeDescription' => 'Svijetle površine i taman tekst.',
			'settings.darkThemeDescription' => 'Tamne površine i svijetao tekst.',
			'settings.themeSaveError' => 'Izgled aplikacije nije moguće spremiti.',
			'settings.language' => 'Jezik',
			'settings.languageTitle' => 'Jezik aplikacije',
			'settings.languageDescription' => 'Odaberite jezik aplikacije.',
			'settings.currentLanguage' => 'Trenutačni jezik aplikacije',
			'settings.selectLanguage' => 'Odaberi jezik',
			'settings.languageSaveError' => 'Jezik aplikacije nije moguće spremiti.',
			'settings.languageName' => 'Hrvatski',
			'settings.about' => 'O aplikaciji',
			'settings.aboutSubtitle' => 'Verzija, informacije i licence',
			'settings.platforms' => 'Platforme',
			'settings.platformNames' => 'Android i iOS',
			'settings.notAvailable' => 'Nije dostupno',
			'settings.version' => 'Verzija',
			'settings.buildNumber' => 'Broj izdanja',
			'settings.legal' => 'Pravne informacije',
			'settings.licenses' => 'Licence otvorenog koda',
			'settings.licensesSubtitle' => 'Pregled licenci korištenih biblioteka',
			'settings.tagline' => 'Pronađi svoje riječi u glazbi.',
			'settings.aboutDescription' => 'Otkrij stihove, spremi omiljene pjesme i izradi kartice za dijeljenje.',
			'lyrics.home' => 'Početna',
			'lyrics.search' => 'Pretraga',
			'lyrics.library' => 'Biblioteka',
			'lyrics.headline' => 'Pronađi svoje riječi u glazbi.',
			'lyrics.intro' => 'Otkrij tekstove, spremi pjesme koje pamtiš i podijeli stihove koji ti znače.',
			'lyrics.recent' => 'Nedavno pregledano',
			'lyrics.noRecent' => 'Pjesme koje otvoriš pojavit će se ovdje.',
			'lyrics.recentSearches' => 'Nedavne pretrage',
			'lyrics.clearSearchHistory' => 'Obriši sve',
			'lyrics.removeSearch' => 'Ukloni pretragu',
			'lyrics.searchHint' => 'Pjesma, izvođač ili album',
			'lyrics.searchPrompt' => 'Pronađi pjesmu i pročitaj stihove.',
			'lyrics.noResults' => 'Nema rezultata',
			'lyrics.tryDifferent' => 'Pokušaj s drugim naslovom ili izvođačem.',
			'lyrics.networkError' => 'Učitavanje nije uspjelo. Provjeri vezu i pokušaj ponovno.',
			'lyrics.saved' => 'Spremljene pjesme',
			'lyrics.noSaved' => 'Tvoje omiljene pjesme pojavit će se ovdje.',
			'lyrics.savedLines' => 'Spremljeni stihovi',
			'lyrics.noLines' => 'Spremi odabrane stihove za kasnije.',
			'lyrics.noLyrics' => 'Stihovi nisu dostupni',
			'lyrics.instrumental' => 'Ova je pjesma instrumentalna.',
			'lyrics.selectHint' => 'Dodirni stihove za odabir.',
			'lyrics.share' => 'Izradi karticu',
			'lyrics.saveLines' => 'Spremi stihove',
			'lyrics.savedMessage' => 'Spremljeno u biblioteku.',
			'lyrics.saveError' => 'Spremanje nije uspjelo.',
			'lyrics.studio' => 'Studio za dijeljenje',
			'lyrics.studioCardSection' => 'Kartica',
			'lyrics.studioTextSection' => 'Tekst',
			'lyrics.studioSongSection' => 'Podaci o pjesmi',
			'lyrics.palette' => 'Boje',
			'lyrics.format' => 'Format',
			'lyrics.square' => 'Kvadrat',
			'lyrics.portrait' => 'Okomito',
			'lyrics.story' => 'Priča',
			'lyrics.shareOptions' => 'Više opcija',
			'lyrics.saveImage' => 'Spremi u galeriju',
			'lyrics.copyLyrics' => 'Kopiraj stihove',
			'lyrics.copiedLyrics' => 'Stihovi su kopirani.',
			'lyrics.imageSaved' => 'Slika je spremljena u galeriju.',
			'lyrics.imageSaveError' => 'Slika nije spremljena. Provjeri dozvole za fotografije i pokušaj ponovno.',
			'lyrics.shareImage' => 'Podijeli sliku',
			'lyrics.shareText' => 'Podijeli tekst',
			'lyrics.shareError' => 'Dijeljenje nije uspjelo.',
			'lyrics.clearSelection' => 'Očisti odabir',
			'lyrics.favourite' => 'Spremi pjesmu',
			'lyrics.unfavourite' => 'Ukloni spremljenu pjesmu',
			'lyrics.removeLine' => 'Ukloni spremljene stihove',
			'lyrics.selectionLimit' => 'Odaberi do 8 stihova i 400 znakova za karticu.',
			'lyrics.missingSong' => 'Pjesma nije pronađena',
			'lyrics.fontSize' => 'Veličina teksta',
			'lyrics.preview' => 'Pretpregled',
			'lyrics.expandPreview' => 'Povećaj pretpregled',
			'lyrics.layout' => 'Raspored',
			'lyrics.layoutClassic' => 'Klasični',
			'lyrics.layoutEditorial' => 'Urednički',
			'lyrics.layoutMinimal' => 'Minimalistički',
			'lyrics.paletteInk' => 'Tinta',
			'lyrics.paletteViolet' => 'Ljubičasta',
			'lyrics.paletteSand' => 'Pijesak',
			'lyrics.paletteTide' => 'Plima',
			'lyrics.paletteRose' => 'Ružičasta',
			'lyrics.paletteSlate' => 'Škriljevac',
			'lyrics.layoutFramed' => 'Uokvireni',
			'lyrics.layoutLinerNotes' => 'Omot albuma',
			'lyrics.paletteMoss' => 'Mahovina',
			'lyrics.paletteAmber' => 'Jantar',
			'lyrics.includeAlbum' => 'Naziv albuma',
			'lyrics.textStyle' => 'Stil teksta',
			'lyrics.bold' => 'Podebljano',
			'lyrics.italic' => 'Kurziv',
			'lyrics.underline' => 'Podcrtano',
			'lyrics.strikethrough' => 'Precrtano',
			_ => null,
		};
	}
}
