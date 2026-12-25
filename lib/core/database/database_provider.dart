import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// Shared provider for the local Drift SQLite database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Reactive stream of saved mistake reports for the Phase 1 Settings review screen.
final localMistakeReportsProvider = StreamProvider<List<LocalMistakeReport>>((ref) {
  return ref.watch(appDatabaseProvider).watchMistakeReports();
});
