import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('ur'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic Companion'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navQuran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get navQuran;

  /// No description provided for @navHadith.
  ///
  /// In en, this message translates to:
  /// **'Hadith'**
  String get navHadith;

  /// No description provided for @navScholars.
  ///
  /// In en, this message translates to:
  /// **'Scholars'**
  String get navScholars;

  /// No description provided for @navPrayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get navPrayer;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSection;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeMode;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @arabicAlwaysAvailable.
  ///
  /// In en, this message translates to:
  /// **'Arabic is always available for Quran and Hadith.'**
  String get arabicAlwaysAvailable;

  /// No description provided for @typographySection.
  ///
  /// In en, this message translates to:
  /// **'Text Size'**
  String get typographySection;

  /// No description provided for @uiFontSize.
  ///
  /// In en, this message translates to:
  /// **'Interface font size'**
  String get uiFontSize;

  /// No description provided for @arabicFontSize.
  ///
  /// In en, this message translates to:
  /// **'Arabic font size'**
  String get arabicFontSize;

  /// No description provided for @arabicPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Arabic font preview (script sample)'**
  String get arabicPreviewLabel;

  /// No description provided for @privacySection.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Sources'**
  String get privacySection;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @noAdsNotice.
  ///
  /// In en, this message translates to:
  /// **'No ads. Location is requested only when you choose GPS.'**
  String get noAdsNotice;

  /// No description provided for @apiComplianceNote.
  ///
  /// In en, this message translates to:
  /// **'Content sources & API terms'**
  String get apiComplianceNote;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get notAvailable;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @noInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternetTitle;

  /// No description provided for @noInternetBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again. Offline data appears when permitted by the source.'**
  String get noInternetBody;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// No description provided for @verifiedLabel.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verifiedLabel;

  /// No description provided for @reportMistake.
  ///
  /// In en, this message translates to:
  /// **'Report a mistake'**
  String get reportMistake;

  /// No description provided for @reportMistakeHint.
  ///
  /// In en, this message translates to:
  /// **'Describe what looks wrong (typo, missing field, wrong reference).'**
  String get reportMistakeHint;

  /// No description provided for @reportSavedLocally.
  ///
  /// In en, this message translates to:
  /// **'Report saved locally. Sending to the admin panel starts in Phase 4.'**
  String get reportSavedLocally;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @homeWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Assalamu Alaikum'**
  String get homeWelcomeTitle;

  /// No description provided for @homeWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Simple, minimalist, source-verified Islamic reference.'**
  String get homeWelcomeSubtitle;

  /// No description provided for @globalSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Global Search'**
  String get globalSearchTitle;

  /// No description provided for @bookmarksTitle.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarksTitle;

  /// No description provided for @historySearchTitle.
  ///
  /// In en, this message translates to:
  /// **'History Search'**
  String get historySearchTitle;

  /// No description provided for @calendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Hijri Calendar'**
  String get calendarTitle;

  /// No description provided for @duasTitle.
  ///
  /// In en, this message translates to:
  /// **'Duas & Adhkar'**
  String get duasTitle;

  /// No description provided for @comingInPhase.
  ///
  /// In en, this message translates to:
  /// **'Planned for Phase {phase}'**
  String comingInPhase(String phase);

  /// No description provided for @stateGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Preview UI States'**
  String get stateGalleryTitle;

  /// No description provided for @stateGallerySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Phase 1 test screen for Loading, Error, No Internet, and Not available.'**
  String get stateGallerySubtitle;

  /// No description provided for @quranPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Surah/Juz lists, distraction-free Reading mode, and Study mode will connect to the official Quran Foundation API via our backend proxy.'**
  String get quranPlaceholderBody;

  /// No description provided for @hadithPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Exactly six collections via the official Sunnah.com API: Sahih al-Bukhari, Sahih Muslim, Sunan Abi Dawud, Jami\' al-Tirmidhi, Sunan al-Nasa\'i, and Sunan Ibn Majah.'**
  String get hadithPlaceholderBody;

  /// No description provided for @scholarsPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Scholar search (including alternate spellings) backed by Wikidata, Wikipedia, and admin-verified entries.'**
  String get scholarsPlaceholderBody;

  /// No description provided for @prayerPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Prayer calculation (adhan library), live countdown, Qibla compass, manual city entry, and Firebase masjid updates.'**
  String get prayerPlaceholderBody;

  /// No description provided for @savedReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Mistake Reports'**
  String get savedReportsTitle;

  /// No description provided for @noSavedReports.
  ///
  /// In en, this message translates to:
  /// **'No reports saved yet.'**
  String get noSavedReports;

  /// No description provided for @resetDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset appearance defaults'**
  String get resetDefaults;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'bn',
    'en',
    'fr',
    'hi',
    'id',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
