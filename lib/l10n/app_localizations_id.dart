// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Islamic Companion';

  @override
  String get navHome => 'Beranda';

  @override
  String get navQuran => 'Quran';

  @override
  String get navHadith => 'Hadis';

  @override
  String get navScholars => 'Ulama';

  @override
  String get navPrayer => 'Shalat';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get appearanceSection => 'Tampilan';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get languageSection => 'Bahasa';

  @override
  String get appLanguage => 'Bahasa aplikasi';

  @override
  String get arabicAlwaysAvailable =>
      'Bahasa Arab selalu tersedia untuk Quran dan Hadis.';

  @override
  String get typographySection => 'Ukuran Teks';

  @override
  String get uiFontSize => 'Ukuran font antarmuka';

  @override
  String get arabicFontSize => 'Ukuran font Arab';

  @override
  String get arabicPreviewLabel => 'Pratinjau font Arab';

  @override
  String get privacySection => 'Privasi & Sumber';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get noAdsNotice =>
      'Tanpa iklan. Lokasi hanya diminta jika Anda memilih GPS.';

  @override
  String get apiComplianceNote => 'Sumber konten & ketentuan API';

  @override
  String get notAvailable => 'Tidak tersedia';

  @override
  String get loading => 'Memuat…';

  @override
  String get retry => 'Coba lagi';

  @override
  String get errorTitle => 'Terjadi kesalahan';

  @override
  String get noInternetTitle => 'Tidak ada koneksi internet';

  @override
  String get noInternetBody => 'Periksa koneksi Anda lalu coba lagi.';

  @override
  String get sourceLabel => 'Sumber';

  @override
  String get verifiedLabel => 'Terverifikasi';

  @override
  String get reportMistake => 'Laporkan kesalahan';

  @override
  String get reportMistakeHint => 'Jelaskan apa yang tampak keliru.';

  @override
  String get reportSavedLocally => 'Laporan disimpan di perangkat.';

  @override
  String get cancel => 'Batal';

  @override
  String get submit => 'Kirim';

  @override
  String get homeWelcomeTitle => 'Assalamu Alaikum';

  @override
  String get homeWelcomeSubtitle =>
      'Aplikasi Islami minimalis dengan sumber terverifikasi.';

  @override
  String get globalSearchTitle => 'Pencarian Global';

  @override
  String get bookmarksTitle => 'Markah';

  @override
  String get historySearchTitle => 'Pencarian Sejarah';

  @override
  String get calendarTitle => 'Kalender Hijriah';

  @override
  String get duasTitle => 'Doa & Dzikir';

  @override
  String comingInPhase(String phase) {
    return 'Direncanakan pada Tahap $phase';
  }

  @override
  String get stateGalleryTitle => 'Pratinjau Status UI';

  @override
  String get stateGallerySubtitle =>
      'Uji layar Memuat, Kesalahan, Tanpa Internet, dan Tidak tersedia.';

  @override
  String get quranPlaceholderBody =>
      'Daftar surah/juz, mode baca, dan mode belajar akan terhubung ke Quran Foundation API di Tahap 2.';

  @override
  String get hadithPlaceholderBody =>
      'Enam kitab hadis dari API resmi Sunnah.com pada Tahap 3.';

  @override
  String get scholarsPlaceholderBody =>
      'Pencarian ulama dari Wikidata, Wikipedia, dan entri terverifikasi pada Tahap 5.';

  @override
  String get prayerPlaceholderBody =>
      'Waktu shalat, kiblat, dan pembaruan masjid Firebase pada Tahap 4.';

  @override
  String get savedReportsTitle => 'Laporan Tersimpan';

  @override
  String get noSavedReports => 'Belum ada laporan.';

  @override
  String get resetDefaults => 'Reset ke default';
}
