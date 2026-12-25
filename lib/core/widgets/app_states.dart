import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../../features/settings/providers/settings_provider.dart';
import '../theme/app_typography.dart';

/// Displays RTL Arabic text using the bundled Amiri font and the user's
/// Arabic font-size setting from Settings.
class ArabicText extends ConsumerWidget {
  const ArabicText(
    this.text, {
    super.key,
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.right,
    this.height = 2.0,
    this.color,
    this.overrideFontSize,
  });

  final String text;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final double height;
  final Color? color;
  final double? overrideFontSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final arabicSize =
        overrideFontSize ?? ref.watch(settingsProvider).arabicFontSize;
    final resolvedColor = color ?? Theme.of(context).colorScheme.onSurface;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Text(
        text,
        textAlign: textAlign,
        // Keep Arabic font size controlled exclusively by the Arabic slider.
        textScaler: TextScaler.noScaling,
        style: AppTypography.arabicStyle(
          fontSize: arabicSize,
          color: resolvedColor,
          fontWeight: fontWeight,
          height: height,
        ),
      ),
    );
  }
}

/// Reusable Loading state view.
class AppLoadingView extends StatelessWidget {
  const AppLoadingView({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Semantics(
          liveRegion: true,
          label: message ?? l10n.loading,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                message ?? l10n.loading,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable Error state view with optional Retry action.
class AppErrorView extends StatelessWidget {
  const AppErrorView({
    super.key,
    this.title,
    this.message,
    this.onRetry,
  });

  final String? title;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 42, color: colors.error),
            const SizedBox(height: 12),
            Text(
              title ?? l10n.errorTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (message != null && message!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Reusable No-Internet state view.
class AppNoInternetView extends StatelessWidget {
  const AppNoInternetView({super.key, this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, size: 42, color: colors.onSurfaceVariant),
            const SizedBox(height: 12),
            Text(
              l10n.noInternetTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.noInternetBody,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Displays an honest "Not available" placeholder whenever a source field is missing.
class NotAvailableText extends StatelessWidget {
  const NotAvailableText({super.key, this.label});

  final String? label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = label == null ? l10n.notAvailable : '$label: ${l10n.notAvailable}';
    return Text(
      text,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontStyle: FontStyle.italic,
          ),
    );
  }
}
