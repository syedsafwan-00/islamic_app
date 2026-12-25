import 'package:material_ui/material_ui.dart';

import '../../../core/models/source_attribution.dart';
import '../../../core/widgets/app_states.dart';
import '../../../core/widgets/source_footer.dart';
import '../../../l10n/app_localizations.dart';

/// Phase 1 preview screen so you can inspect Loading, Error, No Internet,
/// "Not available", and SourceFooter + Report a mistake states.
class StateGalleryScreen extends StatefulWidget {
  const StateGalleryScreen({super.key});

  @override
  State<StateGalleryScreen> createState() => _StateGalleryScreenState();
}

class _StateGalleryScreenState extends State<StateGalleryScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final body = switch (_selectedIndex) {
      0 => const AppLoadingView(),
      1 => AppErrorView(
          message: l10n.errorTitle,
          onRetry: () => setState(() => _selectedIndex = 0),
        ),
      2 => AppNoInternetView(
          onRetry: () => setState(() => _selectedIndex = 0),
        ),
      _ => Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const NotAvailableText(label: 'Field'),
                  const SizedBox(height: 16),
                  const SourceFooter(
                    contentId: 'sample:phase1-demo',
                    section: 'preview',
                    source: SourceAttribution(
                      sourceName: 'Phase 1 UI Preview',
                      editionOrGrader: 'No religious content',
                      isVerified: false,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.stateGalleryTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SegmentedButton<int>(
                segments: [
                  ButtonSegment(value: 0, label: Text(l10n.loading)),
                  ButtonSegment(value: 1, label: Text(l10n.errorTitle)),
                  ButtonSegment(value: 2, label: Text(l10n.noInternetTitle)),
                  ButtonSegment(value: 3, label: Text(l10n.notAvailable)),
                ],
                selected: {_selectedIndex},
                onSelectionChanged: (set) {
                  setState(() => _selectedIndex = set.first);
                },
              ),
            ),
          ),
          const Divider(),
          Expanded(child: body),
        ],
      ),
    );
  }
}
