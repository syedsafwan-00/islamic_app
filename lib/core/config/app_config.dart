/// Central app configuration.
///
/// Notice: NO API keys or secrets are ever placed in this file or anywhere
/// inside the Flutter app. External API secrets stay strictly on our backend.
class AppConfig {
  const AppConfig._();

  /// Placeholder backend base URL (wired to Cloud Functions in Phase 2/4).
  static const String backendBaseUrl = String.fromEnvironment(
    'BACKEND_BASE_URL',
    defaultValue: '',
  );

  /// Terms-aware offline caching flags per provider.
  /// Leave disabled until each provider's Terms of Service are reviewed.
  static const bool allowQuranOfflineCache = false;
  static const bool allowHadithOfflineCache = false;
  static const bool allowWikidataOfflineCache = true;
  static const bool allowMasjidOfflineCache = true;
}
