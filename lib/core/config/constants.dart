import 'dart:ui';

/// Supported UI language descriptor.
class AppLanguageOption {
  const AppLanguageOption({
    required this.code,
    required this.englishName,
    required this.nativeName,
    this.isRtl = false,
  });

  final String code;
  final String englishName;
  final String nativeName;
  final bool isRtl;

  Locale get locale => Locale(code);
}

/// Shared app constants.
class AppConstants {
  const AppConstants._();

  static const String appNamePlaceholder = 'Islamic Companion';

  /// Exactly six supported UI languages (Arabic is always available for Quran & Hadith).
  static const List<AppLanguageOption> supportedLanguages = [
    AppLanguageOption(
      code: 'en',
      englishName: 'English',
      nativeName: 'English',
    ),
    AppLanguageOption(
      code: 'ur',
      englishName: 'Urdu',
      nativeName: 'اردو',
      isRtl: true,
    ),
    AppLanguageOption(
      code: 'hi',
      englishName: 'Hindi',
      nativeName: 'हिन्दी',
    ),
    AppLanguageOption(
      code: 'bn',
      englishName: 'Bengali',
      nativeName: 'বাংলা',
    ),
    AppLanguageOption(
      code: 'id',
      englishName: 'Indonesian',
      nativeName: 'Bahasa Indonesia',
    ),
    AppLanguageOption(
      code: 'fr',
      englishName: 'French',
      nativeName: 'Français',
    ),
  ];

  static List<Locale> get supportedLocales =>
      supportedLanguages.map((l) => l.locale).toList(growable: false);

  /// Font scaling bounds for accessibility and comfortable reading.
  static const double minUiFontScale = 0.85;
  static const double maxUiFontScale = 1.40;
  static const double defaultUiFontScale = 1.0;

  static const double minArabicFontSize = 20.0;
  static const double maxArabicFontSize = 42.0;
  static const double defaultArabicFontSize = 26.0;

  /// Canonical IDs for the exact six Hadith collections used in Phase 3.
  static const List<String> allowedHadithCollections = [
    'bukhari',
    'muslim',
    'abudawud',
    'tirmidhi',
    'nasai',
    'ibnmajah',
  ];

  /// Neutral Arabic script sample (NOT Quran or Hadith text) used purely
  /// to preview the user's chosen Arabic font size in Settings.
  static const String arabicFontPreviewSample = 'أَبْجَدْ هَوَّزْ — خَطٌّ عَرَبِيٌّ وَاضِحٌ';
}
