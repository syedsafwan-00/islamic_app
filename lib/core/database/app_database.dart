import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Stores user bookmarks across Quran, Hadith, Scholars, History, and Duas.
class Bookmarks extends Table {
  TextColumn get canonicalId => text()();
  TextColumn get section => text()();
  TextColumn get title => text()();
  TextColumn get subtitle => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {canonicalId};
}

/// Remembers the last reading position per section (e.g. `quran`, `hadith:bukhari`).
class ReadingPositions extends Table {
  TextColumn get scopeKey => text()();
  TextColumn get canonicalId => text()();
  TextColumn get label => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {scopeKey};
}

/// Stores user-submitted "Report a mistake" items locally until Firebase sync
/// is connected in Phase 4.
class LocalMistakeReports extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get contentId => text()();
  TextColumn get section => text()();
  TextColumn get sourceShown => text()();
  TextColumn get message => text()();
  BoolColumn get syncedToServer => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Stores source-backed cross-section links (enforces required sourceName).
class VerifiedLinks extends Table {
  TextColumn get id => text()();
  TextColumn get fromId => text()();
  TextColumn get toId => text()();
  TextColumn get relation => text()();
  TextColumn get sourceName => text()();
  TextColumn get sourceUrl => text().nullable()();
  BoolColumn get verifiedByAdmin =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get verifiedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Bookmarks,
    ReadingPositions,
    LocalMistakeReports,
    VerifiedLinks,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'islamic_app_db'));

  @override
  int get schemaVersion => 1;

  Future<int> addMistakeReport({
    required String contentId,
    required String section,
    required String sourceShown,
    required String message,
  }) {
    return into(localMistakeReports).insert(
      LocalMistakeReportsCompanion.insert(
        contentId: contentId,
        section: section,
        sourceShown: sourceShown,
        message: message,
      ),
    );
  }

  Stream<List<LocalMistakeReport>> watchMistakeReports() {
    return (select(localMistakeReports)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }
}
