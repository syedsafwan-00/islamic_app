import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../database/database_provider.dart';

/// Reusable button that opens a "Report a mistake" dialog for any content item.
class ReportMistakeButton extends ConsumerWidget {
  const ReportMistakeButton({
    super.key,
    required this.contentId,
    required this.section,
    required this.sourceShown,
    this.compact = false,
  });

  final String contentId;
  final String section;
  final String sourceShown;
  final bool compact;

  Future<void> _openDialog(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController();

    final submittedMessage = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.reportMistake),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$contentId\n${l10n.sourceLabel}: $sourceShown',
                style: Theme.of(dialogContext).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLines: 3,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.reportMistakeHint,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                final text = controller.text.trim();
                if (text.isEmpty) return;
                Navigator.of(dialogContext).pop(text);
              },
              child: Text(l10n.submit),
            ),
          ],
        );
      },
    );

    controller.dispose();
    if (submittedMessage == null || submittedMessage.isEmpty) return;

    final db = ref.read(appDatabaseProvider);
    await db.addMistakeReport(
      contentId: contentId,
      section: section,
      sourceShown: sourceShown,
      message: submittedMessage,
    );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.reportSavedLocally)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    if (compact) {
      return IconButton(
        tooltip: l10n.reportMistake,
        icon: const Icon(Icons.flag_outlined, size: 18),
        onPressed: () => _openDialog(context, ref),
      );
    }

    return TextButton.icon(
      onPressed: () => _openDialog(context, ref),
      icon: const Icon(Icons.flag_outlined, size: 18),
      label: Text(l10n.reportMistake),
    );
  }
}
