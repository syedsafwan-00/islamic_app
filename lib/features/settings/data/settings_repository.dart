import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/constants.dart';

/// Immutable user preferences saved locally on the device.
class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.languageCode = 'en',
    this.uiFontScale = AppConstants.defaultUiFontScale,
    this.arabicFontSize = AppConstants.defaultArabicFontSize,
  });

  final ThemeMode themeMode;
  final String languageCode;
  final double uiFontScale;
  final double arabicFontSize;

  Locale get locale => Locale(languageCode);

  AppSettings copyWith({
    ThemeMode? themeMode,
    String? languageCode,
    double? uiFontScale,
    double? arabicFontSize,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      languageCode: languageCode ?? this.languageCode,
      uiFontScale: uiFontScale ?? this.uiFontScale,
      arabicFontSize: arabicFontSize ?? this.arabicFontSize,
    );
  }
}

/// Reads and writes [AppSettings] using SharedPreferences.
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _themeKey = 'settings.themeMode';
  static const _languageKey = 'settings.languageCode';
  static const _uiFontScaleKey = 'settings.uiFontScale';
  static const _arabicFontSizeKey = 'settings.arabicFontSize';

  AppSettings load() {
    final themeIndex = _prefs.getInt(_themeKey);
    final themeMode = (themeIndex != null &&
            themeIndex >= 0 &&
            themeIndex < ThemeMode.values.length)
        ? ThemeMode.values[themeIndex]
        : ThemeMode.system;

    final savedLang = _prefs.getString(_languageKey) ?? 'en';
    final isSupported =
        AppConstants.supportedLanguages.any((l) => l.code == savedLang);
    final languageCode = isSupported ? savedLang : 'en';

    final uiScale = (_prefs.getDouble(_uiFontScaleKey) ??
            AppConstants.defaultUiFontScale)
        .clamp(AppConstants.minUiFontScale, AppConstants.maxUiFontScale);

    final arabicSize = (_prefs.getDouble(_arabicFontSizeKey) ??
            AppConstants.defaultArabicFontSize)
        .clamp(AppConstants.minArabicFontSize, AppConstants.maxArabicFontSize);

    return AppSettings(
      themeMode: themeMode,
      languageCode: languageCode,
      uiFontScale: uiScale,
      arabicFontSize: arabicSize,
    );
  }

  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setInt(_themeKey, mode.index);

  Future<void> saveLanguageCode(String code) =>
      _prefs.setString(_languageKey, code);

  Future<void> saveUiFontScale(double scale) =>
      _prefs.setDouble(_uiFontScaleKey, scale);

  Future<void> saveArabicFontSize(double size) =>
      _prefs.setDouble(_arabicFontSizeKey, size);

  Future<void> reset() async {
    await _prefs.remove(_themeKey);
    await _prefs.remove(_uiFontScaleKey);
    await _arabicReset();
  }

  Future<void> _arabicReset() => _prefs.remove(_arabicFontSizeKey);
}
