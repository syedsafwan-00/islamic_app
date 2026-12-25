import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/source_attribution.dart';
import '../../../core/widgets/source_footer.dart';
import '../../../l10n/app_localizations.dart';

/// Home tab dashboard (Phase 1 shell).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            tooltip: l10n.settingsTitle,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: colors.primaryContainer.withValues(alpha: 0.55),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.homeWelcomeTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.homeWelcomeSubtitle,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.28,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _QuickCard(
                icon: Icons.search_rounded,
                title: l10n.globalSearchTitle,
                badge: l10n.comingInPhase('6'),
                onTap: () => _showPhaseNote(context, l10n.globalSearchTitle, '6'),
              ),
              _QuickCard(
                icon: Icons.bookmarks_outlined,
                title: l10n.bookmarksTitle,
                badge: l10n.comingInPhase('6'),
                onTap: () => _showPhaseNote(context, l10n.bookmarksTitle, '6'),
              ),
              _QuickCard(
                icon: Icons.history_edu_outlined,
                title: l10n.historySearchTitle,
                badge: l10n.comingInPhase('5'),
                onTap: () => _showPhaseNote(context, l10n.historySearchTitle, '5'),
              ),
              _QuickCard(
                icon: Icons.calendar_month_outlined,
                title: l10n.calendarTitle,
                badge: l10n.comingInPhase('6'),
                onTap: () => _showPhaseNote(context, l10n.calendarTitle, '6'),
              ),
              _QuickCard(
                icon: Icons.menu_book_outlined,
                title: l10n.duasTitle,
                badge: l10n.comingInPhase('6'),
                onTap: () => _showPhaseNote(context, l10n.duasTitle, '6'),
              ),
              _QuickCard(
                icon: Icons.settings_outlined,
                title: l10n.settingsTitle,
                badge: l10n.privacyPolicy,
                onTap: () => context.push('/settings'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const SourceFooter(
            contentId: 'app:phase1-shell',
            section: 'home',
            source: SourceAttribution(
              sourceName: 'Phase 1 App Shell (no religious text yet)',
              isVerified: false,
            ),
          ),
        ],
      ),
    );
  }

  void _showPhaseNote(BuildContext context, String title, String phase) {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title — ${l10n.comingInPhase(phase)}')),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({
    required this.icon,
    required this.title,
    required this.badge,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: colors.primary, size: 24),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    badge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
