// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'ইসলামিক কম্প্যানিয়ন';

  @override
  String get navHome => 'হোম';

  @override
  String get navQuran => 'কুরআন';

  @override
  String get navHadith => 'হাদিস';

  @override
  String get navScholars => 'আলেমগণ';

  @override
  String get navPrayer => 'নামাজ';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get appearanceSection => 'চেহারা';

  @override
  String get themeMode => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'লাইট';

  @override
  String get themeDark => 'ডার্ক';

  @override
  String get languageSection => 'ভাষা';

  @override
  String get appLanguage => 'অ্যাপের ভাষা';

  @override
  String get arabicAlwaysAvailable =>
      'কুরআন ও হাদিসের জন্য আরবি সর্বদা উপলব্ধ থাকবে।';

  @override
  String get typographySection => 'ফন্ট সাইজ';

  @override
  String get uiFontSize => 'ইন্টারফেস ফন্ট সাইজ';

  @override
  String get arabicFontSize => 'আরবি ফন্ট সাইজ';

  @override
  String get arabicPreviewLabel => 'আরবি ফন্ট নমুনা';

  @override
  String get privacySection => 'গোপনীয়তা ও উৎস';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get noAdsNotice =>
      'কোনো বিজ্ঞাপন নেই। শুধুমাত্র GPS বেছে নিলে লোকেশন চাওয়া হবে।';

  @override
  String get apiComplianceNote => 'উৎস ও API শর্তাবলী';

  @override
  String get notAvailable => 'উপলব্ধ নয়';

  @override
  String get loading => 'লোড হচ্ছে…';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get errorTitle => 'কিছু ভুল হয়েছে';

  @override
  String get noInternetTitle => 'ইন্টারনেট সংযোগ নেই';

  @override
  String get noInternetBody => 'সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get sourceLabel => 'উৎস';

  @override
  String get verifiedLabel => 'যাচাইকৃত';

  @override
  String get reportMistake => 'ভুল রিপোর্ট করুন';

  @override
  String get reportMistakeHint => 'কী ভুল মনে হচ্ছে তা লিখুন।';

  @override
  String get reportSavedLocally => 'রিপোর্ট ডিভাইসে সংরক্ষিত হয়েছে।';

  @override
  String get cancel => 'বাতিল';

  @override
  String get submit => 'জমা দিন';

  @override
  String get homeWelcomeTitle => 'আসসালামু আলাইকুম';

  @override
  String get homeWelcomeSubtitle => 'সহজ ও যাচাইকৃত উৎসভিত্তিক ইসলামিক অ্যাপ।';

  @override
  String get globalSearchTitle => 'সর্বজনীন অনুসন্ধান';

  @override
  String get bookmarksTitle => 'বুকমার্ক';

  @override
  String get historySearchTitle => 'ইতিহাস অনুসন্ধান';

  @override
  String get calendarTitle => 'হিজরি ক্যালেন্ডার';

  @override
  String get duasTitle => 'দোয়া ও যিকির';

  @override
  String comingInPhase(String phase) {
    return 'ধাপ $phase-এ আসছে';
  }

  @override
  String get stateGalleryTitle => 'UI অবস্থা প্রিভিউ';

  @override
  String get stateGallerySubtitle =>
      'লোডিং, ত্রুটি ও অফলাইন স্ক্রিন পরীক্ষা করুন।';

  @override
  String get quranPlaceholderBody => 'ধাপ ২-এ কুরআন ফাউন্ডেশন API যুক্ত হবে।';

  @override
  String get hadithPlaceholderBody =>
      'ধাপ ৩-এ Sunnah.com API থেকে ছয়টি হাদিস গ্রন্থ যুক্ত হবে।';

  @override
  String get scholarsPlaceholderBody => 'ধাপ ৫-এ আলেমদের অনুসন্ধান যুক্ত হবে।';

  @override
  String get prayerPlaceholderBody =>
      'ধাপ ৪-এ নামাজের সময়, কিবলা ও মসজিদ আপডেট যুক্ত হবে।';

  @override
  String get savedReportsTitle => 'সংরক্ষিত রিপোর্ট';

  @override
  String get noSavedReports => 'এখনো কোনো রিপোর্ট নেই।';

  @override
  String get resetDefaults => 'ডিফল্ট রিসেট করুন';
}
