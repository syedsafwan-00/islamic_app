// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Islamic Companion';

  @override
  String get navHome => 'Accueil';

  @override
  String get navQuran => 'Coran';

  @override
  String get navHadith => 'Hadith';

  @override
  String get navScholars => 'Savants';

  @override
  String get navPrayer => 'Prière';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get appearanceSection => 'Apparence';

  @override
  String get themeMode => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get languageSection => 'Langue';

  @override
  String get appLanguage => 'Langue de l\'application';

  @override
  String get arabicAlwaysAvailable =>
      'L\'arabe est toujours disponible pour le Coran et les Hadiths.';

  @override
  String get typographySection => 'Taille du texte';

  @override
  String get uiFontSize => 'Taille de police de l\'interface';

  @override
  String get arabicFontSize => 'Taille de police arabe';

  @override
  String get arabicPreviewLabel => 'Aperçu de la police arabe';

  @override
  String get privacySection => 'Confidentialité et sources';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get noAdsNotice =>
      'Aucune publicité. La localisation est demandée uniquement si vous choisissez le GPS.';

  @override
  String get apiComplianceNote => 'Sources et conditions des API';

  @override
  String get notAvailable => 'Non disponible';

  @override
  String get loading => 'Chargement…';

  @override
  String get retry => 'Réessayer';

  @override
  String get errorTitle => 'Une erreur s\'est produite';

  @override
  String get noInternetTitle => 'Pas de connexion internet';

  @override
  String get noInternetBody => 'Vérifiez votre connexion et réessayez.';

  @override
  String get sourceLabel => 'Source';

  @override
  String get verifiedLabel => 'Vérifié';

  @override
  String get reportMistake => 'Signaler une erreur';

  @override
  String get reportMistakeHint => 'Décrivez ce qui semble incorrect.';

  @override
  String get reportSavedLocally => 'Signalement enregistré localement.';

  @override
  String get cancel => 'Annuler';

  @override
  String get submit => 'Envoyer';

  @override
  String get homeWelcomeTitle => 'Assalamu Alaikum';

  @override
  String get homeWelcomeSubtitle =>
      'Application islamique minimaliste aux sources vérifiées.';

  @override
  String get globalSearchTitle => 'Recherche globale';

  @override
  String get bookmarksTitle => 'Favoris';

  @override
  String get historySearchTitle => 'Histoire';

  @override
  String get calendarTitle => 'Calendrier hégirien';

  @override
  String get duasTitle => 'Invocations & Adhkar';

  @override
  String comingInPhase(String phase) {
    return 'Prévu à la Phase $phase';
  }

  @override
  String get stateGalleryTitle => 'Aperçu des états UI';

  @override
  String get stateGallerySubtitle =>
      'Tester les états Chargement, Erreur, Hors ligne et Non disponible.';

  @override
  String get quranPlaceholderBody =>
      'Les modes Lecture et Étude se connecteront à l\'API Quran Foundation à la Phase 2.';

  @override
  String get hadithPlaceholderBody =>
      'Six recueils via l\'API officielle Sunnah.com à la Phase 3.';

  @override
  String get scholarsPlaceholderBody =>
      'Recherche de savants via Wikidata, Wikipédia et entrées vérifiées à la Phase 5.';

  @override
  String get prayerPlaceholderBody =>
      'Horaires de prière, Qibla et mises à jour mosquée Firebase à la Phase 4.';

  @override
  String get savedReportsTitle => 'Signalements enregistrés';

  @override
  String get noSavedReports => 'Aucun signalement enregistré.';

  @override
  String get resetDefaults => 'Réinitialiser les réglages';
}
