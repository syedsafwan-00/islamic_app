import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/constants.dart';
import '../data/settings_repository.dart';

/// Overridden in `main.dart` once SharedPreferences finishes initializing.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(sharedPreferencesProvider));
});

/// Manages live theme, language, and font-size settings across the app.
class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() {
    return ref.watch(settingsRepositoryProvider).load();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await ref.read(settingsRepositoryProvider).saveThemeMode(mode);
  }

  Future<void> setLanguageCode(String code) async {
    final valid = AppConstants.supportedLanguages.any((l) => l.code == code);
    if (!valid) return;
    state = state.copyWith(languageCode: code);
    await ref.read(settingsRepositoryProvider).saveLanguageCode(code);
  }

  Future<void> setUiFontScale(double scale) async {
    final clamped =
        scale.clamp(AppConstants.minUiFontScale, AppConstants.maxUiFontScale);
    state = state.copyWith(uiFontScale: clamped);
    await ref.read(settingsRepositoryProvider).saveUiFontScale(clamped);
  }

  Future<void> setArabicFontSize(double size) async {
    final clamped = size.clamp(
      AppConstants.minArabicFontSize,
      AppConstants.maxArabicFontSize,
    );
    state = state.copyWith(arabicFontSize: clamped);
    await ref.read(settingsRepositoryProvider).saveArabicFontSize(clamped);
  }

  Future<void> resetAppearance() async {
    await ref.read(settingsRepositoryProvider).reset();
    state = state.copyWith(
      themeMode: ThemeMode.system,
      uiFontScale: AppConstants.defaultUiFontScale,
      arabicFontSize: AppConstants.defaultArabicFontSize,
    );
  }
}

final settingsProvider =
    NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);
