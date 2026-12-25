import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../models/source_attribution.dart';
import 'report_mistake_button.dart';

/// Standard source attribution footer attached to every content item.
class SourceFooter extends StatelessWidget {
  const SourceFooter({
    super.key,
    required this.contentId,
    required this.section,
    required this.source,
  });

  final String contentId;
  final String section;
  final SourceAttribution source;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    final editionPart =
        source.editionOrGrader != null ? ' • ${source.editionOrGrader}' : '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            source.isVerified ? Icons.verified_outlined : Icons.menu_book_outlined,
            size: 16,
            color: source.isVerified ? colors.primary : colors.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${l10n.sourceLabel}: ${source.sourceName}$editionPart',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          ReportMistakeButton(
            contentId: contentId,
            section: section,
            sourceShown: '${source.sourceName}$editionPart',
            compact: true,
          ),
        ],
      ),
    );
  }
}
