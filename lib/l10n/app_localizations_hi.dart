// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'इस्लामिक कंपेनियन';

  @override
  String get navHome => 'होम';

  @override
  String get navQuran => 'क़ुरआन';

  @override
  String get navHadith => 'हदीस';

  @override
  String get navScholars => 'विद्वान';

  @override
  String get navPrayer => 'नमाज़';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get appearanceSection => 'दिखावट';

  @override
  String get themeMode => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get languageSection => 'भाषा';

  @override
  String get appLanguage => 'ऐप भाषा';

  @override
  String get arabicAlwaysAvailable =>
      'क़ुरआन और हदीस के लिए अरबी हमेशा उपलब्ध रहेगी।';

  @override
  String get typographySection => 'फ़ॉन्ट आकार';

  @override
  String get uiFontSize => 'इंटरफ़ेस फ़ॉन्ट आकार';

  @override
  String get arabicFontSize => 'अरबी फ़ॉन्ट आकार';

  @override
  String get arabicPreviewLabel => 'अरबी फ़ॉन्ट पूर्वावलोकन';

  @override
  String get privacySection => 'गोपनीयता और स्रोत';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get noAdsNotice =>
      'कोई विज्ञापन नहीं। लोकेशन केवल GPS चुनने पर मांगी जाएगी।';

  @override
  String get apiComplianceNote => 'स्रोत और API नियम';

  @override
  String get notAvailable => 'उपलब्ध नहीं';

  @override
  String get loading => 'लोड हो रहा है…';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get errorTitle => 'कुछ गलत हो गया';

  @override
  String get noInternetTitle => 'इंटरनेट कनेक्शन नहीं है';

  @override
  String get noInternetBody => 'अपना कनेक्शन जांचें और फिर प्रयास करें।';

  @override
  String get sourceLabel => 'स्रोत';

  @override
  String get verifiedLabel => 'सत्यापित';

  @override
  String get reportMistake => 'गलती की रिपोर्ट करें';

  @override
  String get reportMistakeHint => 'बताएं कि क्या गलत है।';

  @override
  String get reportSavedLocally => 'रिपोर्ट डिवाइस पर सेव हो गई।';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get submit => 'जमा करें';

  @override
  String get homeWelcomeTitle => 'अस्सलामु अलैकुम';

  @override
  String get homeWelcomeSubtitle => 'सरल और प्रमाणित स्रोतों पर आधारित ऐप।';

  @override
  String get globalSearchTitle => 'ग्लोबल खोज';

  @override
  String get bookmarksTitle => 'बुकमार्क';

  @override
  String get historySearchTitle => 'इतिहास खोज';

  @override
  String get calendarTitle => 'हिजरी कैलेंडर';

  @override
  String get duasTitle => 'दुआएं और अज़कार';

  @override
  String comingInPhase(String phase) {
    return 'चरण $phase में योजनाबद्ध';
  }

  @override
  String get stateGalleryTitle => 'UI स्टेट पूर्वावलोकन';

  @override
  String get stateGallerySubtitle =>
      'लोडिंग, त्रुटि और ऑफ़लाइन स्क्रीन जांचें।';

  @override
  String get quranPlaceholderBody =>
      'क़ुरआन फ़ाउंडेशन API से चरण 2 में जुड़ेगा।';

  @override
  String get hadithPlaceholderBody =>
      'Sunnah.com आधिकारिक API से छह किताबें चरण 3 में।';

  @override
  String get scholarsPlaceholderBody => 'विद्वानों की खोज चरण 5 में।';

  @override
  String get prayerPlaceholderBody =>
      'नमाज़ समय, क़िबला और मस्जिद अपडेट चरण 4 में।';

  @override
  String get savedReportsTitle => 'सेव की गई रिपोर्ट';

  @override
  String get noSavedReports => 'अभी कोई रिपोर्ट नहीं है।';

  @override
  String get resetDefaults => 'डिफ़ॉल्ट रीसेट करें';
}
