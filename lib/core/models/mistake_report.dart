/// Data model for user-submitted "Report a mistake" feedback.
/// Stored locally in Phase 1 and synced to Firestore in Phase 4.
class MistakeReport {
  const MistakeReport({
    required this.contentId,
    required this.section,
    required this.sourceShown,
    required this.message,
    required this.createdAt,
  });

  final String contentId;
  final String section;
  final String sourceShown;
  final String message;
  final DateTime createdAt;
}
