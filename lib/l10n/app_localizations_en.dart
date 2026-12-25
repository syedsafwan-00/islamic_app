// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Islamic Companion';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Quran';

  @override
  String get navHadith => 'Hadith';

  @override
  String get navScholars => 'Scholars';

  @override
  String get navPrayer => 'Prayer';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearanceSection => 'Appearance';

  @override
  String get themeMode => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageSection => 'Language';

  @override
  String get appLanguage => 'App language';

  @override
  String get arabicAlwaysAvailable =>
      'Arabic is always available for Quran and Hadith.';

  @override
  String get typographySection => 'Text Size';

  @override
  String get uiFontSize => 'Interface font size';

  @override
  String get arabicFontSize => 'Arabic font size';

  @override
  String get arabicPreviewLabel => 'Arabic font preview (script sample)';

  @override
  String get privacySection => 'Privacy & Sources';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get noAdsNotice =>
      'No ads. Location is requested only when you choose GPS.';

  @override
  String get apiComplianceNote => 'Content sources & API terms';

  @override
  String get notAvailable => 'Not available';

  @override
  String get loading => 'Loading…';

  @override
  String get retry => 'Retry';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get noInternetTitle => 'No internet connection';

  @override
  String get noInternetBody =>
      'Check your connection and try again. Offline data appears when permitted by the source.';

  @override
  String get sourceLabel => 'Source';

  @override
  String get verifiedLabel => 'Verified';

  @override
  String get reportMistake => 'Report a mistake';

  @override
  String get reportMistakeHint =>
      'Describe what looks wrong (typo, missing field, wrong reference).';

  @override
  String get reportSavedLocally =>
      'Report saved locally. Sending to the admin panel starts in Phase 4.';

  @override
  String get cancel => 'Cancel';

  @override
  String get submit => 'Submit';

  @override
  String get homeWelcomeTitle => 'Assalamu Alaikum';

  @override
  String get homeWelcomeSubtitle =>
      'Simple, minimalist, source-verified Islamic reference.';

  @override
  String get globalSearchTitle => 'Global Search';

  @override
  String get bookmarksTitle => 'Bookmarks';

  @override
  String get historySearchTitle => 'History Search';

  @override
  String get calendarTitle => 'Hijri Calendar';

  @override
  String get duasTitle => 'Duas & Adhkar';

  @override
  String comingInPhase(String phase) {
    return 'Planned for Phase $phase';
  }

  @override
  String get stateGalleryTitle => 'Preview UI States';

  @override
  String get stateGallerySubtitle =>
      'Phase 1 test screen for Loading, Error, No Internet, and Not available.';

  @override
  String get quranPlaceholderBody =>
      'Surah/Juz lists, distraction-free Reading mode, and Study mode will connect to the official Quran Foundation API via our backend proxy.';

  @override
  String get hadithPlaceholderBody =>
      'Exactly six collections via the official Sunnah.com API: Sahih al-Bukhari, Sahih Muslim, Sunan Abi Dawud, Jami\' al-Tirmidhi, Sunan al-Nasa\'i, and Sunan Ibn Majah.';

  @override
  String get scholarsPlaceholderBody =>
      'Scholar search (including alternate spellings) backed by Wikidata, Wikipedia, and admin-verified entries.';

  @override
  String get prayerPlaceholderBody =>
      'Prayer calculation (adhan library), live countdown, Qibla compass, manual city entry, and Firebase masjid updates.';

  @override
  String get savedReportsTitle => 'Saved Mistake Reports';

  @override
  String get noSavedReports => 'No reports saved yet.';

  @override
  String get resetDefaults => 'Reset appearance defaults';
}
