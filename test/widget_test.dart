import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islamic_app/app.dart';
import 'package:islamic_app/core/config/constants.dart';
import 'package:islamic_app/core/models/canonical_id.dart';
import 'package:islamic_app/features/settings/providers/settings_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('CanonicalId parses and formats known prefixes', () {
    final ayah = CanonicalId.ayah(2, 255);
    expect(ayah.raw, 'quran:2:255');
    expect(CanonicalId.tryParse('quran:2:255'), ayah);

    final hadith = CanonicalId.hadith('bukhari', '1', '1');
    expect(hadith.raw, 'hadith:bukhari:1:1');
    expect(CanonicalId.tryParse(hadith.raw)?.type, ContentEntityType.hadith);

    expect(CanonicalId.tryParse('invalid'), isNull);
    expect(CanonicalId.tryParse('unknown:123'), isNull);
  });

  test('AppConstants enforces exactly 6 UI languages and 6 Hadith books', () {
    expect(AppConstants.supportedLanguages.length, 6);
    expect(AppConstants.allowedHadithCollections, [
      'bukhari',
      'muslim',
      'abudawud',
      'tirmidhi',
      'nasai',
      'ibnmajah',
    ]);
  });

  testWidgets('Phase 1 shell renders 5 tabs and switches to Urdu RTL',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const IslamicApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Verify all 5 bottom navigation destinations exist.
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quran'), findsOneWidget);
    expect(find.text('Hadith'), findsOneWidget);
    expect(find.text('Scholars'), findsOneWidget);
    expect(find.text('Prayer'), findsOneWidget);

    // Navigate to Quran tab.
    await tester.tap(find.text('Quran'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Quran Foundation API'), findsWidgets);

    // Open Settings and switch to Urdu (RTL).
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.text('اردو'));
    await tester.pumpAndSettle();

    final directionality = Directionality.of(
      tester.element(find.byType(Scaffold).first),
    );
    expect(directionality, TextDirection.rtl);
    expect(prefs.getString('settings.languageCode'), 'ur');
  });
}
