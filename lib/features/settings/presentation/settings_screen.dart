import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/constants.dart';
import '../../../core/widgets/app_states.dart';
import '../../../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';

/// Settings screen: theme mode, 6-language switcher (RTL for Urdu),
/// UI & Arabic font-size sliders, privacy policy, and UI state preview.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionTitle(l10n.appearanceSection),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.themeMode, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text(l10n.themeSystem),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text(l10n.themeLight),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text(l10n.themeDark),
                        ),
                      ],
                      selected: {settings.themeMode},
                      onSelectionChanged: (set) =>
                          notifier.setThemeMode(set.first),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _SectionTitle(l10n.languageSection),
          Card(
            child: RadioGroup<String>(
              groupValue: settings.languageCode,
              onChanged: (value) {
                if (value != null) notifier.setLanguageCode(value);
              },
              child: Column(
                children: [
                  for (final lang in AppConstants.supportedLanguages)
                    RadioListTile<String>(
                      value: lang.code,
                      title: Text(lang.nativeName),
                      subtitle: Text(
                        lang.isRtl ? '${lang.englishName} (RTL)' : lang.englishName,
                      ),
                    ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.arabicAlwaysAvailable,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _SectionTitle(l10n.typographySection),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(child: Text(l10n.uiFontSize)),
                      Text('${(settings.uiFontScale * 100).round()}%'),
                    ],
                  ),
                  Slider(
                    value: settings.uiFontScale,
                    min: AppConstants.minUiFontScale,
                    max: AppConstants.maxUiFontScale,
                    divisions: 11,
                    label: '${(settings.uiFontScale * 100).round()}%',
                    onChanged: notifier.setUiFontScale,
                  ),
                  const Divider(),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(child: Text(l10n.arabicFontSize)),
                      Text('${settings.arabicFontSize.round()} pt'),
                    ],
                  ),
                  Slider(
                    value: settings.arabicFontSize,
                    min: AppConstants.minArabicFontSize,
                    max: AppConstants.maxArabicFontSize,
                    divisions: 11,
                    label: '${settings.arabicFontSize.round()} pt',
                    onChanged: notifier.setArabicFontSize,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.arabicPreviewLabel,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest
                          .withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const ArabicText(
                      AppConstants.arabicFontPreviewSample,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: notifier.resetAppearance,
                      child: Text(l10n.resetDefaults),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _SectionTitle(l10n.privacySection),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: Text(l10n.privacyPolicy),
                  subtitle: Text(l10n.noAdsNotice),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/settings/privacy'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.visibility_outlined),
                  title: Text(l10n.stateGalleryTitle),
                  subtitle: Text(l10n.stateGallerySubtitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/settings/states'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: Text(l10n.savedReportsTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/settings/reports'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}
