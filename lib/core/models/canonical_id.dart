/// Unique, stable identifier format shared across all app sections.
///
/// Examples:
/// - `quran:2:255`
/// - `hadith:bukhari:1:1`
/// - `scholar:Q85965`
/// - `event:badr-624`
/// - `dua:morning-1`
/// - `masjid:doc123`
enum ContentEntityType { quran, surah, hadith, scholar, event, dua, masjid }

class CanonicalId {
  const CanonicalId({
    required this.type,
    required this.raw,
  });

  final ContentEntityType type;
  final String raw;

  factory CanonicalId.ayah(int surah, int ayah) => CanonicalId(
        type: ContentEntityType.quran,
        raw: 'quran:$surah:$ayah',
      );

  factory CanonicalId.surah(int surah) => CanonicalId(
        type: ContentEntityType.surah,
        raw: 'surah:$surah',
      );

  factory CanonicalId.hadith(String collection, String book, String number) =>
      CanonicalId(
        type: ContentEntityType.hadith,
        raw: 'hadith:$collection:$book:$number',
      );

  factory CanonicalId.scholar(String id) => CanonicalId(
        type: ContentEntityType.scholar,
        raw: 'scholar:$id',
      );

  factory CanonicalId.event(String slug) => CanonicalId(
        type: ContentEntityType.event,
        raw: 'event:$slug',
      );

  static CanonicalId? tryParse(String value) {
    final trimmed = value.trim();
    final colonIndex = trimmed.indexOf(':');
    if (colonIndex <= 0 || colonIndex == trimmed.length - 1) {
      return null;
    }
    final prefix = trimmed.substring(0, colonIndex);
    final match = ContentEntityType.values
        .where((e) => e.name == prefix)
        .firstOrNull;
    if (match == null) return null;
    return CanonicalId(type: match, raw: trimmed);
  }

  @override
  String toString() => raw;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is CanonicalId && other.raw == raw);

  @override
  int get hashCode => raw.hashCode;
}
