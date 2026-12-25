/// Source attribution attached to every content item in the app.
class SourceAttribution {
  const SourceAttribution({
    required this.sourceName,
    this.editionOrGrader,
    this.referenceUrl,
    this.lastVerifiedOrFetched,
    this.isVerified = false,
  });

  final String sourceName;
  final String? editionOrGrader;
  final String? referenceUrl;
  final DateTime? lastVerifiedOrFetched;
  final bool isVerified;
}
