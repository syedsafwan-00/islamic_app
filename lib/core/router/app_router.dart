import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/home_screen.dart';
import '../../features/settings/presentation/privacy_policy_screen.dart';
import '../../features/settings/presentation/saved_reports_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/settings/presentation/state_gallery_screen.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/phase_placeholder_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// 5-tab navigation shell preserving tab state and proper Back navigation.
final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return _MainShellScaffold(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/quran',
              builder: (context, state) {
                final l10n = AppLocalizations.of(context);
                return PhasePlaceholderScreen(
                  title: l10n.navQuran,
                  icon: Icons.auto_stories_outlined,
                  phaseLabel: '2',
                  description: l10n.quranPlaceholderBody,
                  sourceNote: 'Quran Foundation API',
                );
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/hadith',
              builder: (context, state) {
                final l10n = AppLocalizations.of(context);
                return PhasePlaceholderScreen(
                  title: l10n.navHadith,
                  icon: Icons.library_books_outlined,
                  phaseLabel: '3',
                  description: l10n.hadithPlaceholderBody,
                  sourceNote: 'Sunnah.com Official API',
                );
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/scholars',
              builder: (context, state) {
                final l10n = AppLocalizations.of(context);
                return PhasePlaceholderScreen(
                  title: l10n.navScholars,
                  icon: Icons.school_outlined,
                  phaseLabel: '5',
                  description: l10n.scholarsPlaceholderBody,
                  sourceNote: 'Wikidata, Wikipedia & Verified Entries',
                );
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/prayer',
              builder: (context, state) {
                final l10n = AppLocalizations.of(context);
                return PhasePlaceholderScreen(
                  title: l10n.navPrayer,
                  icon: Icons.access_time_outlined,
                  phaseLabel: '4',
                  description: l10n.prayerPlaceholderBody,
                  sourceNote: 'adhan library & Firebase Firestore',
                );
              },
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/settings',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const SettingsScreen(),
      routes: [
        GoRoute(
          path: 'privacy',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const PrivacyPolicyScreen(),
        ),
        GoRoute(
          path: 'states',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const StateGalleryScreen(),
        ),
        GoRoute(
          path: 'reports',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const SavedReportsScreen(),
        ),
      ],
    ),
  ],
);

class _MainShellScaffold extends StatelessWidget {
  const _MainShellScaffold({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.auto_stories_outlined),
            selectedIcon: const Icon(Icons.auto_stories_rounded),
            label: l10n.navQuran,
          ),
          NavigationDestination(
            icon: const Icon(Icons.library_books_outlined),
            selectedIcon: const Icon(Icons.library_books_rounded),
            label: l10n.navHadith,
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school_rounded),
            label: l10n.navScholars,
          ),
          NavigationDestination(
            icon: const Icon(Icons.access_time_outlined),
            selectedIcon: const Icon(Icons.access_time_filled_rounded),
            label: l10n.navPrayer,
          ),
        ],
      ),
    );
  }
}
