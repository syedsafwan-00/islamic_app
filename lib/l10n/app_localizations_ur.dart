// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'اسلامک کمپینین';

  @override
  String get navHome => 'ہوم';

  @override
  String get navQuran => 'قرآن';

  @override
  String get navHadith => 'حدیث';

  @override
  String get navScholars => 'علماء';

  @override
  String get navPrayer => 'نماز';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get appearanceSection => 'ظاہری شکل';

  @override
  String get themeMode => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get languageSection => 'زبان';

  @override
  String get appLanguage => 'ایپ کی زبان';

  @override
  String get arabicAlwaysAvailable =>
      'قرآن اور حدیث کے لیے عربی ہمیشہ دستیاب رہے گی۔';

  @override
  String get typographySection => 'خط کا سائز';

  @override
  String get uiFontSize => 'انٹرفیس فونٹ سائز';

  @override
  String get arabicFontSize => 'عربی فونٹ سائز';

  @override
  String get arabicPreviewLabel => 'عربی فونٹ کا نمونہ';

  @override
  String get privacySection => 'رازداری اور ذرائع';

  @override
  String get privacyPolicy => 'رازداری کی پالیسی';

  @override
  String get noAdsNotice =>
      'کوئی اشتہار نہیں۔ لوکیشن صرف آپ کے GPS منتخب کرنے پر مانگی جائے گی۔';

  @override
  String get apiComplianceNote => 'مواد کے ذرائع اور API شرائط';

  @override
  String get notAvailable => 'دستیاب نہیں';

  @override
  String get loading => 'لوڈ ہو رہا ہے…';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get errorTitle => 'کچھ غلط ہو گیا';

  @override
  String get noInternetTitle => 'انٹرنیٹ کنکشن نہیں ہے';

  @override
  String get noInternetBody => 'اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get sourceLabel => 'ماخذ';

  @override
  String get verifiedLabel => 'تصدیق شدہ';

  @override
  String get reportMistake => 'غلطی کی اطلاع دیں';

  @override
  String get reportMistakeHint =>
      'بتائیں کہ کیا غلط ہے (املا، غائب معلومات، غلط حوالہ)۔';

  @override
  String get reportSavedLocally => 'اطلاع مقامی طور پر محفوظ ہو گئی۔';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get submit => 'جمع کریں';

  @override
  String get homeWelcomeTitle => 'السلام علیکم';

  @override
  String get homeWelcomeSubtitle => 'سادہ اور مستند ذرائع پر مبنی اسلامی ایپ۔';

  @override
  String get globalSearchTitle => 'عالمی تلاش';

  @override
  String get bookmarksTitle => 'بک مارکس';

  @override
  String get historySearchTitle => 'تاریخ کی تلاش';

  @override
  String get calendarTitle => 'ہجری کیلنڈر';

  @override
  String get duasTitle => 'دعائیں اور اذکار';

  @override
  String comingInPhase(String phase) {
    return 'مرحلہ $phase کے لیے منصوبہ بند';
  }

  @override
  String get stateGalleryTitle => 'UI اسٹیٹس کا جائزہ';

  @override
  String get stateGallerySubtitle =>
      'لوڈنگ، خرابی، بغیر انٹرنیٹ اور دستیاب نہیں اسکرینز کی جانچ۔';

  @override
  String get quranPlaceholderBody =>
      'قرآن فاؤنڈیشن API کے ذریعے سورہ، پارہ، مطالعہ اور تلاوت کے موڈ مرحلہ 2 میں شامل ہوں گے۔';

  @override
  String get hadithPlaceholderBody =>
      'Sunnah.com کے سرکاری API سے صحاح ستہ مرحلہ 3 میں شامل ہوں گی۔';

  @override
  String get scholarsPlaceholderBody =>
      'وکی ڈیٹا، وکی پیڈیا اور تصدیق شدہ اندراجات سے علماء کی تلاش مرحلہ 5 میں۔';

  @override
  String get prayerPlaceholderBody =>
      'نماز کے اوقات، قبلہ کمپاس اور مسجد ٹائمنگز مرحلہ 4 میں۔';

  @override
  String get savedReportsTitle => 'محفوظ شدہ اطلاعات';

  @override
  String get noSavedReports => 'ابھی کوئی اطلاع محفوظ نہیں۔';

  @override
  String get resetDefaults => 'پہلے جیسی ترتیبات بحال کریں';
}
