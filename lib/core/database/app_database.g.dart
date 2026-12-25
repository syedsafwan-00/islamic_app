// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $BookmarksTable extends Bookmarks
    with TableInfo<$BookmarksTable, Bookmark> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BookmarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _canonicalIdMeta = const VerificationMeta(
    'canonicalId',
  );
  @override
  late final GeneratedColumn<String> canonicalId = GeneratedColumn<String>(
    'canonical_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectionMeta = const VerificationMeta(
    'section',
  );
  @override
  late final GeneratedColumn<String> section = GeneratedColumn<String>(
    'section',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtitleMeta = const VerificationMeta(
    'subtitle',
  );
  @override
  late final GeneratedColumn<String> subtitle = GeneratedColumn<String>(
    'subtitle',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    canonicalId,
    section,
    title,
    subtitle,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bookmark> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('canonical_id')) {
      context.handle(
        _canonicalIdMeta,
        canonicalId.isAcceptableOrUnknown(
          data['canonical_id']!,
          _canonicalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_canonicalIdMeta);
    }
    if (data.containsKey('section')) {
      context.handle(
        _sectionMeta,
        section.isAcceptableOrUnknown(data['section']!, _sectionMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('subtitle')) {
      context.handle(
        _subtitleMeta,
        subtitle.isAcceptableOrUnknown(data['subtitle']!, _subtitleMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {canonicalId};
  @override
  Bookmark map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bookmark(
      canonicalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical_id'],
      )!,
      section: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      subtitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitle'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BookmarksTable createAlias(String alias) {
    return $BookmarksTable(attachedDatabase, alias);
  }
}

class Bookmark extends DataClass implements Insertable<Bookmark> {
  final String canonicalId;
  final String section;
  final String title;
  final String? subtitle;
  final String? note;
  final DateTime createdAt;
  const Bookmark({
    required this.canonicalId,
    required this.section,
    required this.title,
    this.subtitle,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['canonical_id'] = Variable<String>(canonicalId);
    map['section'] = Variable<String>(section);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || subtitle != null) {
      map['subtitle'] = Variable<String>(subtitle);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BookmarksCompanion toCompanion(bool nullToAbsent) {
    return BookmarksCompanion(
      canonicalId: Value(canonicalId),
      section: Value(section),
      title: Value(title),
      subtitle: subtitle == null && nullToAbsent
          ? const Value.absent()
          : Value(subtitle),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory Bookmark.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bookmark(
      canonicalId: serializer.fromJson<String>(json['canonicalId']),
      section: serializer.fromJson<String>(json['section']),
      title: serializer.fromJson<String>(json['title']),
      subtitle: serializer.fromJson<String?>(json['subtitle']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'canonicalId': serializer.toJson<String>(canonicalId),
      'section': serializer.toJson<String>(section),
      'title': serializer.toJson<String>(title),
      'subtitle': serializer.toJson<String?>(subtitle),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Bookmark copyWith({
    String? canonicalId,
    String? section,
    String? title,
    Value<String?> subtitle = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => Bookmark(
    canonicalId: canonicalId ?? this.canonicalId,
    section: section ?? this.section,
    title: title ?? this.title,
    subtitle: subtitle.present ? subtitle.value : this.subtitle,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  Bookmark copyWithCompanion(BookmarksCompanion data) {
    return Bookmark(
      canonicalId: data.canonicalId.present
          ? data.canonicalId.value
          : this.canonicalId,
      section: data.section.present ? data.section.value : this.section,
      title: data.title.present ? data.title.value : this.title,
      subtitle: data.subtitle.present ? data.subtitle.value : this.subtitle,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bookmark(')
          ..write('canonicalId: $canonicalId, ')
          ..write('section: $section, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(canonicalId, section, title, subtitle, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bookmark &&
          other.canonicalId == this.canonicalId &&
          other.section == this.section &&
          other.title == this.title &&
          other.subtitle == this.subtitle &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class BookmarksCompanion extends UpdateCompanion<Bookmark> {
  final Value<String> canonicalId;
  final Value<String> section;
  final Value<String> title;
  final Value<String?> subtitle;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const BookmarksCompanion({
    this.canonicalId = const Value.absent(),
    this.section = const Value.absent(),
    this.title = const Value.absent(),
    this.subtitle = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BookmarksCompanion.insert({
    required String canonicalId,
    required String section,
    required String title,
    this.subtitle = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : canonicalId = Value(canonicalId),
       section = Value(section),
       title = Value(title);
  static Insertable<Bookmark> custom({
    Expression<String>? canonicalId,
    Expression<String>? section,
    Expression<String>? title,
    Expression<String>? subtitle,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (canonicalId != null) 'canonical_id': canonicalId,
      if (section != null) 'section': section,
      if (title != null) 'title': title,
      if (subtitle != null) 'subtitle': subtitle,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BookmarksCompanion copyWith({
    Value<String>? canonicalId,
    Value<String>? section,
    Value<String>? title,
    Value<String?>? subtitle,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return BookmarksCompanion(
      canonicalId: canonicalId ?? this.canonicalId,
      section: section ?? this.section,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (canonicalId.present) {
      map['canonical_id'] = Variable<String>(canonicalId.value);
    }
    if (section.present) {
      map['section'] = Variable<String>(section.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (subtitle.present) {
      map['subtitle'] = Variable<String>(subtitle.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BookmarksCompanion(')
          ..write('canonicalId: $canonicalId, ')
          ..write('section: $section, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReadingPositionsTable extends ReadingPositions
    with TableInfo<$ReadingPositionsTable, ReadingPosition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadingPositionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scopeKeyMeta = const VerificationMeta(
    'scopeKey',
  );
  @override
  late final GeneratedColumn<String> scopeKey = GeneratedColumn<String>(
    'scope_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _canonicalIdMeta = const VerificationMeta(
    'canonicalId',
  );
  @override
  late final GeneratedColumn<String> canonicalId = GeneratedColumn<String>(
    'canonical_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    scopeKey,
    canonicalId,
    label,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reading_positions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadingPosition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('scope_key')) {
      context.handle(
        _scopeKeyMeta,
        scopeKey.isAcceptableOrUnknown(data['scope_key']!, _scopeKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeKeyMeta);
    }
    if (data.containsKey('canonical_id')) {
      context.handle(
        _canonicalIdMeta,
        canonicalId.isAcceptableOrUnknown(
          data['canonical_id']!,
          _canonicalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_canonicalIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scopeKey};
  @override
  ReadingPosition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadingPosition(
      scopeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_key'],
      )!,
      canonicalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReadingPositionsTable createAlias(String alias) {
    return $ReadingPositionsTable(attachedDatabase, alias);
  }
}

class ReadingPosition extends DataClass implements Insertable<ReadingPosition> {
  final String scopeKey;
  final String canonicalId;
  final String? label;
  final DateTime updatedAt;
  const ReadingPosition({
    required this.scopeKey,
    required this.canonicalId,
    this.label,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['scope_key'] = Variable<String>(scopeKey);
    map['canonical_id'] = Variable<String>(canonicalId);
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(label);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReadingPositionsCompanion toCompanion(bool nullToAbsent) {
    return ReadingPositionsCompanion(
      scopeKey: Value(scopeKey),
      canonicalId: Value(canonicalId),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReadingPosition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadingPosition(
      scopeKey: serializer.fromJson<String>(json['scopeKey']),
      canonicalId: serializer.fromJson<String>(json['canonicalId']),
      label: serializer.fromJson<String?>(json['label']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scopeKey': serializer.toJson<String>(scopeKey),
      'canonicalId': serializer.toJson<String>(canonicalId),
      'label': serializer.toJson<String?>(label),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReadingPosition copyWith({
    String? scopeKey,
    String? canonicalId,
    Value<String?> label = const Value.absent(),
    DateTime? updatedAt,
  }) => ReadingPosition(
    scopeKey: scopeKey ?? this.scopeKey,
    canonicalId: canonicalId ?? this.canonicalId,
    label: label.present ? label.value : this.label,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReadingPosition copyWithCompanion(ReadingPositionsCompanion data) {
    return ReadingPosition(
      scopeKey: data.scopeKey.present ? data.scopeKey.value : this.scopeKey,
      canonicalId: data.canonicalId.present
          ? data.canonicalId.value
          : this.canonicalId,
      label: data.label.present ? data.label.value : this.label,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadingPosition(')
          ..write('scopeKey: $scopeKey, ')
          ..write('canonicalId: $canonicalId, ')
          ..write('label: $label, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(scopeKey, canonicalId, label, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingPosition &&
          other.scopeKey == this.scopeKey &&
          other.canonicalId == this.canonicalId &&
          other.label == this.label &&
          other.updatedAt == this.updatedAt);
}

class ReadingPositionsCompanion extends UpdateCompanion<ReadingPosition> {
  final Value<String> scopeKey;
  final Value<String> canonicalId;
  final Value<String?> label;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ReadingPositionsCompanion({
    this.scopeKey = const Value.absent(),
    this.canonicalId = const Value.absent(),
    this.label = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadingPositionsCompanion.insert({
    required String scopeKey,
    required String canonicalId,
    this.label = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : scopeKey = Value(scopeKey),
       canonicalId = Value(canonicalId);
  static Insertable<ReadingPosition> custom({
    Expression<String>? scopeKey,
    Expression<String>? canonicalId,
    Expression<String>? label,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (scopeKey != null) 'scope_key': scopeKey,
      if (canonicalId != null) 'canonical_id': canonicalId,
      if (label != null) 'label': label,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadingPositionsCompanion copyWith({
    Value<String>? scopeKey,
    Value<String>? canonicalId,
    Value<String?>? label,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReadingPositionsCompanion(
      scopeKey: scopeKey ?? this.scopeKey,
      canonicalId: canonicalId ?? this.canonicalId,
      label: label ?? this.label,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scopeKey.present) {
      map['scope_key'] = Variable<String>(scopeKey.value);
    }
    if (canonicalId.present) {
      map['canonical_id'] = Variable<String>(canonicalId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadingPositionsCompanion(')
          ..write('scopeKey: $scopeKey, ')
          ..write('canonicalId: $canonicalId, ')
          ..write('label: $label, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalMistakeReportsTable extends LocalMistakeReports
    with TableInfo<$LocalMistakeReportsTable, LocalMistakeReport> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMistakeReportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _contentIdMeta = const VerificationMeta(
    'contentId',
  );
  @override
  late final GeneratedColumn<String> contentId = GeneratedColumn<String>(
    'content_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectionMeta = const VerificationMeta(
    'section',
  );
  @override
  late final GeneratedColumn<String> section = GeneratedColumn<String>(
    'section',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceShownMeta = const VerificationMeta(
    'sourceShown',
  );
  @override
  late final GeneratedColumn<String> sourceShown = GeneratedColumn<String>(
    'source_shown',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedToServerMeta = const VerificationMeta(
    'syncedToServer',
  );
  @override
  late final GeneratedColumn<bool> syncedToServer = GeneratedColumn<bool>(
    'synced_to_server',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced_to_server" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contentId,
    section,
    sourceShown,
    message,
    syncedToServer,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_mistake_reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalMistakeReport> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content_id')) {
      context.handle(
        _contentIdMeta,
        contentId.isAcceptableOrUnknown(data['content_id']!, _contentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_contentIdMeta);
    }
    if (data.containsKey('section')) {
      context.handle(
        _sectionMeta,
        section.isAcceptableOrUnknown(data['section']!, _sectionMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionMeta);
    }
    if (data.containsKey('source_shown')) {
      context.handle(
        _sourceShownMeta,
        sourceShown.isAcceptableOrUnknown(
          data['source_shown']!,
          _sourceShownMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceShownMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('synced_to_server')) {
      context.handle(
        _syncedToServerMeta,
        syncedToServer.isAcceptableOrUnknown(
          data['synced_to_server']!,
          _syncedToServerMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalMistakeReport map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMistakeReport(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_id'],
      )!,
      section: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section'],
      )!,
      sourceShown: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_shown'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      syncedToServer: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced_to_server'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalMistakeReportsTable createAlias(String alias) {
    return $LocalMistakeReportsTable(attachedDatabase, alias);
  }
}

class LocalMistakeReport extends DataClass
    implements Insertable<LocalMistakeReport> {
  final int id;
  final String contentId;
  final String section;
  final String sourceShown;
  final String message;
  final bool syncedToServer;
  final DateTime createdAt;
  const LocalMistakeReport({
    required this.id,
    required this.contentId,
    required this.section,
    required this.sourceShown,
    required this.message,
    required this.syncedToServer,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content_id'] = Variable<String>(contentId);
    map['section'] = Variable<String>(section);
    map['source_shown'] = Variable<String>(sourceShown);
    map['message'] = Variable<String>(message);
    map['synced_to_server'] = Variable<bool>(syncedToServer);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalMistakeReportsCompanion toCompanion(bool nullToAbsent) {
    return LocalMistakeReportsCompanion(
      id: Value(id),
      contentId: Value(contentId),
      section: Value(section),
      sourceShown: Value(sourceShown),
      message: Value(message),
      syncedToServer: Value(syncedToServer),
      createdAt: Value(createdAt),
    );
  }

  factory LocalMistakeReport.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMistakeReport(
      id: serializer.fromJson<int>(json['id']),
      contentId: serializer.fromJson<String>(json['contentId']),
      section: serializer.fromJson<String>(json['section']),
      sourceShown: serializer.fromJson<String>(json['sourceShown']),
      message: serializer.fromJson<String>(json['message']),
      syncedToServer: serializer.fromJson<bool>(json['syncedToServer']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contentId': serializer.toJson<String>(contentId),
      'section': serializer.toJson<String>(section),
      'sourceShown': serializer.toJson<String>(sourceShown),
      'message': serializer.toJson<String>(message),
      'syncedToServer': serializer.toJson<bool>(syncedToServer),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalMistakeReport copyWith({
    int? id,
    String? contentId,
    String? section,
    String? sourceShown,
    String? message,
    bool? syncedToServer,
    DateTime? createdAt,
  }) => LocalMistakeReport(
    id: id ?? this.id,
    contentId: contentId ?? this.contentId,
    section: section ?? this.section,
    sourceShown: sourceShown ?? this.sourceShown,
    message: message ?? this.message,
    syncedToServer: syncedToServer ?? this.syncedToServer,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalMistakeReport copyWithCompanion(LocalMistakeReportsCompanion data) {
    return LocalMistakeReport(
      id: data.id.present ? data.id.value : this.id,
      contentId: data.contentId.present ? data.contentId.value : this.contentId,
      section: data.section.present ? data.section.value : this.section,
      sourceShown: data.sourceShown.present
          ? data.sourceShown.value
          : this.sourceShown,
      message: data.message.present ? data.message.value : this.message,
      syncedToServer: data.syncedToServer.present
          ? data.syncedToServer.value
          : this.syncedToServer,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMistakeReport(')
          ..write('id: $id, ')
          ..write('contentId: $contentId, ')
          ..write('section: $section, ')
          ..write('sourceShown: $sourceShown, ')
          ..write('message: $message, ')
          ..write('syncedToServer: $syncedToServer, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    contentId,
    section,
    sourceShown,
    message,
    syncedToServer,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMistakeReport &&
          other.id == this.id &&
          other.contentId == this.contentId &&
          other.section == this.section &&
          other.sourceShown == this.sourceShown &&
          other.message == this.message &&
          other.syncedToServer == this.syncedToServer &&
          other.createdAt == this.createdAt);
}

class LocalMistakeReportsCompanion extends UpdateCompanion<LocalMistakeReport> {
  final Value<int> id;
  final Value<String> contentId;
  final Value<String> section;
  final Value<String> sourceShown;
  final Value<String> message;
  final Value<bool> syncedToServer;
  final Value<DateTime> createdAt;
  const LocalMistakeReportsCompanion({
    this.id = const Value.absent(),
    this.contentId = const Value.absent(),
    this.section = const Value.absent(),
    this.sourceShown = const Value.absent(),
    this.message = const Value.absent(),
    this.syncedToServer = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LocalMistakeReportsCompanion.insert({
    this.id = const Value.absent(),
    required String contentId,
    required String section,
    required String sourceShown,
    required String message,
    this.syncedToServer = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : contentId = Value(contentId),
       section = Value(section),
       sourceShown = Value(sourceShown),
       message = Value(message);
  static Insertable<LocalMistakeReport> custom({
    Expression<int>? id,
    Expression<String>? contentId,
    Expression<String>? section,
    Expression<String>? sourceShown,
    Expression<String>? message,
    Expression<bool>? syncedToServer,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contentId != null) 'content_id': contentId,
      if (section != null) 'section': section,
      if (sourceShown != null) 'source_shown': sourceShown,
      if (message != null) 'message': message,
      if (syncedToServer != null) 'synced_to_server': syncedToServer,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LocalMistakeReportsCompanion copyWith({
    Value<int>? id,
    Value<String>? contentId,
    Value<String>? section,
    Value<String>? sourceShown,
    Value<String>? message,
    Value<bool>? syncedToServer,
    Value<DateTime>? createdAt,
  }) {
    return LocalMistakeReportsCompanion(
      id: id ?? this.id,
      contentId: contentId ?? this.contentId,
      section: section ?? this.section,
      sourceShown: sourceShown ?? this.sourceShown,
      message: message ?? this.message,
      syncedToServer: syncedToServer ?? this.syncedToServer,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contentId.present) {
      map['content_id'] = Variable<String>(contentId.value);
    }
    if (section.present) {
      map['section'] = Variable<String>(section.value);
    }
    if (sourceShown.present) {
      map['source_shown'] = Variable<String>(sourceShown.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (syncedToServer.present) {
      map['synced_to_server'] = Variable<bool>(syncedToServer.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMistakeReportsCompanion(')
          ..write('id: $id, ')
          ..write('contentId: $contentId, ')
          ..write('section: $section, ')
          ..write('sourceShown: $sourceShown, ')
          ..write('message: $message, ')
          ..write('syncedToServer: $syncedToServer, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $VerifiedLinksTable extends VerifiedLinks
    with TableInfo<$VerifiedLinksTable, VerifiedLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VerifiedLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromIdMeta = const VerificationMeta('fromId');
  @override
  late final GeneratedColumn<String> fromId = GeneratedColumn<String>(
    'from_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toIdMeta = const VerificationMeta('toId');
  @override
  late final GeneratedColumn<String> toId = GeneratedColumn<String>(
    'to_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relationMeta = const VerificationMeta(
    'relation',
  );
  @override
  late final GeneratedColumn<String> relation = GeneratedColumn<String>(
    'relation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceNameMeta = const VerificationMeta(
    'sourceName',
  );
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
    'source_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verifiedByAdminMeta = const VerificationMeta(
    'verifiedByAdmin',
  );
  @override
  late final GeneratedColumn<bool> verifiedByAdmin = GeneratedColumn<bool>(
    'verified_by_admin',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("verified_by_admin" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _verifiedAtMeta = const VerificationMeta(
    'verifiedAt',
  );
  @override
  late final GeneratedColumn<DateTime> verifiedAt = GeneratedColumn<DateTime>(
    'verified_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fromId,
    toId,
    relation,
    sourceName,
    sourceUrl,
    verifiedByAdmin,
    verifiedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'verified_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<VerifiedLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('from_id')) {
      context.handle(
        _fromIdMeta,
        fromId.isAcceptableOrUnknown(data['from_id']!, _fromIdMeta),
      );
    } else if (isInserting) {
      context.missing(_fromIdMeta);
    }
    if (data.containsKey('to_id')) {
      context.handle(
        _toIdMeta,
        toId.isAcceptableOrUnknown(data['to_id']!, _toIdMeta),
      );
    } else if (isInserting) {
      context.missing(_toIdMeta);
    }
    if (data.containsKey('relation')) {
      context.handle(
        _relationMeta,
        relation.isAcceptableOrUnknown(data['relation']!, _relationMeta),
      );
    } else if (isInserting) {
      context.missing(_relationMeta);
    }
    if (data.containsKey('source_name')) {
      context.handle(
        _sourceNameMeta,
        sourceName.isAcceptableOrUnknown(data['source_name']!, _sourceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceNameMeta);
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    if (data.containsKey('verified_by_admin')) {
      context.handle(
        _verifiedByAdminMeta,
        verifiedByAdmin.isAcceptableOrUnknown(
          data['verified_by_admin']!,
          _verifiedByAdminMeta,
        ),
      );
    }
    if (data.containsKey('verified_at')) {
      context.handle(
        _verifiedAtMeta,
        verifiedAt.isAcceptableOrUnknown(data['verified_at']!, _verifiedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VerifiedLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VerifiedLink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      fromId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_id'],
      )!,
      toId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_id'],
      )!,
      relation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relation'],
      )!,
      sourceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name'],
      )!,
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
      verifiedByAdmin: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}verified_by_admin'],
      )!,
      verifiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}verified_at'],
      ),
    );
  }

  @override
  $VerifiedLinksTable createAlias(String alias) {
    return $VerifiedLinksTable(attachedDatabase, alias);
  }
}

class VerifiedLink extends DataClass implements Insertable<VerifiedLink> {
  final String id;
  final String fromId;
  final String toId;
  final String relation;
  final String sourceName;
  final String? sourceUrl;
  final bool verifiedByAdmin;
  final DateTime? verifiedAt;
  const VerifiedLink({
    required this.id,
    required this.fromId,
    required this.toId,
    required this.relation,
    required this.sourceName,
    this.sourceUrl,
    required this.verifiedByAdmin,
    this.verifiedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['from_id'] = Variable<String>(fromId);
    map['to_id'] = Variable<String>(toId);
    map['relation'] = Variable<String>(relation);
    map['source_name'] = Variable<String>(sourceName);
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    map['verified_by_admin'] = Variable<bool>(verifiedByAdmin);
    if (!nullToAbsent || verifiedAt != null) {
      map['verified_at'] = Variable<DateTime>(verifiedAt);
    }
    return map;
  }

  VerifiedLinksCompanion toCompanion(bool nullToAbsent) {
    return VerifiedLinksCompanion(
      id: Value(id),
      fromId: Value(fromId),
      toId: Value(toId),
      relation: Value(relation),
      sourceName: Value(sourceName),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
      verifiedByAdmin: Value(verifiedByAdmin),
      verifiedAt: verifiedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(verifiedAt),
    );
  }

  factory VerifiedLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VerifiedLink(
      id: serializer.fromJson<String>(json['id']),
      fromId: serializer.fromJson<String>(json['fromId']),
      toId: serializer.fromJson<String>(json['toId']),
      relation: serializer.fromJson<String>(json['relation']),
      sourceName: serializer.fromJson<String>(json['sourceName']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
      verifiedByAdmin: serializer.fromJson<bool>(json['verifiedByAdmin']),
      verifiedAt: serializer.fromJson<DateTime?>(json['verifiedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'fromId': serializer.toJson<String>(fromId),
      'toId': serializer.toJson<String>(toId),
      'relation': serializer.toJson<String>(relation),
      'sourceName': serializer.toJson<String>(sourceName),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
      'verifiedByAdmin': serializer.toJson<bool>(verifiedByAdmin),
      'verifiedAt': serializer.toJson<DateTime?>(verifiedAt),
    };
  }

  VerifiedLink copyWith({
    String? id,
    String? fromId,
    String? toId,
    String? relation,
    String? sourceName,
    Value<String?> sourceUrl = const Value.absent(),
    bool? verifiedByAdmin,
    Value<DateTime?> verifiedAt = const Value.absent(),
  }) => VerifiedLink(
    id: id ?? this.id,
    fromId: fromId ?? this.fromId,
    toId: toId ?? this.toId,
    relation: relation ?? this.relation,
    sourceName: sourceName ?? this.sourceName,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
    verifiedByAdmin: verifiedByAdmin ?? this.verifiedByAdmin,
    verifiedAt: verifiedAt.present ? verifiedAt.value : this.verifiedAt,
  );
  VerifiedLink copyWithCompanion(VerifiedLinksCompanion data) {
    return VerifiedLink(
      id: data.id.present ? data.id.value : this.id,
      fromId: data.fromId.present ? data.fromId.value : this.fromId,
      toId: data.toId.present ? data.toId.value : this.toId,
      relation: data.relation.present ? data.relation.value : this.relation,
      sourceName: data.sourceName.present
          ? data.sourceName.value
          : this.sourceName,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      verifiedByAdmin: data.verifiedByAdmin.present
          ? data.verifiedByAdmin.value
          : this.verifiedByAdmin,
      verifiedAt: data.verifiedAt.present
          ? data.verifiedAt.value
          : this.verifiedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VerifiedLink(')
          ..write('id: $id, ')
          ..write('fromId: $fromId, ')
          ..write('toId: $toId, ')
          ..write('relation: $relation, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('verifiedByAdmin: $verifiedByAdmin, ')
          ..write('verifiedAt: $verifiedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fromId,
    toId,
    relation,
    sourceName,
    sourceUrl,
    verifiedByAdmin,
    verifiedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VerifiedLink &&
          other.id == this.id &&
          other.fromId == this.fromId &&
          other.toId == this.toId &&
          other.relation == this.relation &&
          other.sourceName == this.sourceName &&
          other.sourceUrl == this.sourceUrl &&
          other.verifiedByAdmin == this.verifiedByAdmin &&
          other.verifiedAt == this.verifiedAt);
}

class VerifiedLinksCompanion extends UpdateCompanion<VerifiedLink> {
  final Value<String> id;
  final Value<String> fromId;
  final Value<String> toId;
  final Value<String> relation;
  final Value<String> sourceName;
  final Value<String?> sourceUrl;
  final Value<bool> verifiedByAdmin;
  final Value<DateTime?> verifiedAt;
  final Value<int> rowid;
  const VerifiedLinksCompanion({
    this.id = const Value.absent(),
    this.fromId = const Value.absent(),
    this.toId = const Value.absent(),
    this.relation = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.verifiedByAdmin = const Value.absent(),
    this.verifiedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VerifiedLinksCompanion.insert({
    required String id,
    required String fromId,
    required String toId,
    required String relation,
    required String sourceName,
    this.sourceUrl = const Value.absent(),
    this.verifiedByAdmin = const Value.absent(),
    this.verifiedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       fromId = Value(fromId),
       toId = Value(toId),
       relation = Value(relation),
       sourceName = Value(sourceName);
  static Insertable<VerifiedLink> custom({
    Expression<String>? id,
    Expression<String>? fromId,
    Expression<String>? toId,
    Expression<String>? relation,
    Expression<String>? sourceName,
    Expression<String>? sourceUrl,
    Expression<bool>? verifiedByAdmin,
    Expression<DateTime>? verifiedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fromId != null) 'from_id': fromId,
      if (toId != null) 'to_id': toId,
      if (relation != null) 'relation': relation,
      if (sourceName != null) 'source_name': sourceName,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (verifiedByAdmin != null) 'verified_by_admin': verifiedByAdmin,
      if (verifiedAt != null) 'verified_at': verifiedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VerifiedLinksCompanion copyWith({
    Value<String>? id,
    Value<String>? fromId,
    Value<String>? toId,
    Value<String>? relation,
    Value<String>? sourceName,
    Value<String?>? sourceUrl,
    Value<bool>? verifiedByAdmin,
    Value<DateTime?>? verifiedAt,
    Value<int>? rowid,
  }) {
    return VerifiedLinksCompanion(
      id: id ?? this.id,
      fromId: fromId ?? this.fromId,
      toId: toId ?? this.toId,
      relation: relation ?? this.relation,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      verifiedByAdmin: verifiedByAdmin ?? this.verifiedByAdmin,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fromId.present) {
      map['from_id'] = Variable<String>(fromId.value);
    }
    if (toId.present) {
      map['to_id'] = Variable<String>(toId.value);
    }
    if (relation.present) {
      map['relation'] = Variable<String>(relation.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (verifiedByAdmin.present) {
      map['verified_by_admin'] = Variable<bool>(verifiedByAdmin.value);
    }
    if (verifiedAt.present) {
      map['verified_at'] = Variable<DateTime>(verifiedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VerifiedLinksCompanion(')
          ..write('id: $id, ')
          ..write('fromId: $fromId, ')
          ..write('toId: $toId, ')
          ..write('relation: $relation, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('verifiedByAdmin: $verifiedByAdmin, ')
          ..write('verifiedAt: $verifiedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BookmarksTable bookmarks = $BookmarksTable(this);
  late final $ReadingPositionsTable readingPositions = $ReadingPositionsTable(
    this,
  );
  late final $LocalMistakeReportsTable localMistakeReports =
      $LocalMistakeReportsTable(this);
  late final $VerifiedLinksTable verifiedLinks = $VerifiedLinksTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    bookmarks,
    readingPositions,
    localMistakeReports,
    verifiedLinks,
  ];
}

typedef $$BookmarksTableCreateCompanionBuilder = BookmarksCompanion Function({
  required String canonicalId,
  required String section,
  required String title,
  Value<String?> subtitle,
  Value<String?> note,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$BookmarksTableUpdateCompanionBuilder = BookmarksCompanion Function({
  Value<String> canonicalId,
  Value<String> section,
  Value<String> title,
  Value<String?> subtitle,
  Value<String?> note,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$BookmarksTableFilterComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get canonicalId => $composableBuilder(
    column: $table.canonicalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BookmarksTableOrderingComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get canonicalId => $composableBuilder(
    column: $table.canonicalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BookmarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get canonicalId => $composableBuilder(
    column: $table.canonicalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get section =>
      $composableBuilder(column: $table.section, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get subtitle =>
      $composableBuilder(column: $table.subtitle, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BookmarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BookmarksTable,
          Bookmark,
          $$BookmarksTableFilterComposer,
          $$BookmarksTableOrderingComposer,
          $$BookmarksTableAnnotationComposer,
          $$BookmarksTableCreateCompanionBuilder,
          $$BookmarksTableUpdateCompanionBuilder,
          (Bookmark, BaseReferences<_$AppDatabase, $BookmarksTable, Bookmark>),
          Bookmark,
          PrefetchHooks Function()
        > {
  $$BookmarksTableTableManager(_$AppDatabase db, $BookmarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> canonicalId = const Value.absent(),
                Value<String> section = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> subtitle = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BookmarksCompanion(
                canonicalId: canonicalId,
                section: section,
                title: title,
                subtitle: subtitle,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String canonicalId,
                required String section,
                required String title,
                Value<String?> subtitle = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BookmarksCompanion.insert(
                canonicalId: canonicalId,
                section: section,
                title: title,
                subtitle: subtitle,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BookmarksTable, Bookmark>(table),
                  BaseReferences<_$AppDatabase, $BookmarksTable, Bookmark>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BookmarksTable,
      Bookmark,
      $$BookmarksTableFilterComposer,
      $$BookmarksTableOrderingComposer,
      $$BookmarksTableAnnotationComposer,
      $$BookmarksTableCreateCompanionBuilder,
      $$BookmarksTableUpdateCompanionBuilder,
      (Bookmark, BaseReferences<_$AppDatabase, $BookmarksTable, Bookmark>),
      Bookmark,
      PrefetchHooks Function()
    >;
typedef $$ReadingPositionsTableCreateCompanionBuilder =
    ReadingPositionsCompanion Function({
      required String scopeKey,
      required String canonicalId,
      Value<String?> label,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ReadingPositionsTableUpdateCompanionBuilder =
    ReadingPositionsCompanion Function({
      Value<String> scopeKey,
      Value<String> canonicalId,
      Value<String?> label,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ReadingPositionsTableFilterComposer
    extends Composer<_$AppDatabase, $ReadingPositionsTable> {
  $$ReadingPositionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get scopeKey => $composableBuilder(
    column: $table.scopeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canonicalId => $composableBuilder(
    column: $table.canonicalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReadingPositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReadingPositionsTable> {
  $$ReadingPositionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get scopeKey => $composableBuilder(
    column: $table.scopeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canonicalId => $composableBuilder(
    column: $table.canonicalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReadingPositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReadingPositionsTable> {
  $$ReadingPositionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get scopeKey =>
      $composableBuilder(column: $table.scopeKey, builder: (column) => column);

  GeneratedColumn<String> get canonicalId => $composableBuilder(
    column: $table.canonicalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ReadingPositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReadingPositionsTable,
          ReadingPosition,
          $$ReadingPositionsTableFilterComposer,
          $$ReadingPositionsTableOrderingComposer,
          $$ReadingPositionsTableAnnotationComposer,
          $$ReadingPositionsTableCreateCompanionBuilder,
          $$ReadingPositionsTableUpdateCompanionBuilder,
          (
            ReadingPosition,
            BaseReferences<
              _$AppDatabase,
              $ReadingPositionsTable,
              ReadingPosition
            >,
          ),
          ReadingPosition,
          PrefetchHooks Function()
        > {
  $$ReadingPositionsTableTableManager(
    _$AppDatabase db,
    $ReadingPositionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadingPositionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadingPositionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReadingPositionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scopeKey = const Value.absent(),
                Value<String> canonicalId = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingPositionsCompanion(
                scopeKey: scopeKey,
                canonicalId: canonicalId,
                label: label,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String scopeKey,
                required String canonicalId,
                Value<String?> label = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingPositionsCompanion.insert(
                scopeKey: scopeKey,
                canonicalId: canonicalId,
                label: label,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReadingPositionsTable, ReadingPosition>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReadingPositionsTable,
                    ReadingPosition
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReadingPositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReadingPositionsTable,
      ReadingPosition,
      $$ReadingPositionsTableFilterComposer,
      $$ReadingPositionsTableOrderingComposer,
      $$ReadingPositionsTableAnnotationComposer,
      $$ReadingPositionsTableCreateCompanionBuilder,
      $$ReadingPositionsTableUpdateCompanionBuilder,
      (
        ReadingPosition,
        BaseReferences<_$AppDatabase, $ReadingPositionsTable, ReadingPosition>,
      ),
      ReadingPosition,
      PrefetchHooks Function()
    >;
typedef $$LocalMistakeReportsTableCreateCompanionBuilder =
    LocalMistakeReportsCompanion Function({
      Value<int> id,
      required String contentId,
      required String section,
      required String sourceShown,
      required String message,
      Value<bool> syncedToServer,
      Value<DateTime> createdAt,
    });
typedef $$LocalMistakeReportsTableUpdateCompanionBuilder =
    LocalMistakeReportsCompanion Function({
      Value<int> id,
      Value<String> contentId,
      Value<String> section,
      Value<String> sourceShown,
      Value<String> message,
      Value<bool> syncedToServer,
      Value<DateTime> createdAt,
    });

class $$LocalMistakeReportsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalMistakeReportsTable> {
  $$LocalMistakeReportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentId => $composableBuilder(
    column: $table.contentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceShown => $composableBuilder(
    column: $table.sourceShown,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncedToServer => $composableBuilder(
    column: $table.syncedToServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalMistakeReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalMistakeReportsTable> {
  $$LocalMistakeReportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentId => $composableBuilder(
    column: $table.contentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceShown => $composableBuilder(
    column: $table.sourceShown,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncedToServer => $composableBuilder(
    column: $table.syncedToServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalMistakeReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalMistakeReportsTable> {
  $$LocalMistakeReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contentId =>
      $composableBuilder(column: $table.contentId, builder: (column) => column);

  GeneratedColumn<String> get section =>
      $composableBuilder(column: $table.section, builder: (column) => column);

  GeneratedColumn<String> get sourceShown => $composableBuilder(
    column: $table.sourceShown,
    builder: (column) => column,
  );

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<bool> get syncedToServer => $composableBuilder(
    column: $table.syncedToServer,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalMistakeReportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalMistakeReportsTable,
          LocalMistakeReport,
          $$LocalMistakeReportsTableFilterComposer,
          $$LocalMistakeReportsTableOrderingComposer,
          $$LocalMistakeReportsTableAnnotationComposer,
          $$LocalMistakeReportsTableCreateCompanionBuilder,
          $$LocalMistakeReportsTableUpdateCompanionBuilder,
          (
            LocalMistakeReport,
            BaseReferences<
              _$AppDatabase,
              $LocalMistakeReportsTable,
              LocalMistakeReport
            >,
          ),
          LocalMistakeReport,
          PrefetchHooks Function()
        > {
  $$LocalMistakeReportsTableTableManager(
    _$AppDatabase db,
    $LocalMistakeReportsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMistakeReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalMistakeReportsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalMistakeReportsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> contentId = const Value.absent(),
                Value<String> section = const Value.absent(),
                Value<String> sourceShown = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<bool> syncedToServer = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => LocalMistakeReportsCompanion(
                id: id,
                contentId: contentId,
                section: section,
                sourceShown: sourceShown,
                message: message,
                syncedToServer: syncedToServer,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String contentId,
                required String section,
                required String sourceShown,
                required String message,
                Value<bool> syncedToServer = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => LocalMistakeReportsCompanion.insert(
                id: id,
                contentId: contentId,
                section: section,
                sourceShown: sourceShown,
                message: message,
                syncedToServer: syncedToServer,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalMistakeReportsTable, LocalMistakeReport>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalMistakeReportsTable,
                    LocalMistakeReport
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalMistakeReportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalMistakeReportsTable,
      LocalMistakeReport,
      $$LocalMistakeReportsTableFilterComposer,
      $$LocalMistakeReportsTableOrderingComposer,
      $$LocalMistakeReportsTableAnnotationComposer,
      $$LocalMistakeReportsTableCreateCompanionBuilder,
      $$LocalMistakeReportsTableUpdateCompanionBuilder,
      (
        LocalMistakeReport,
        BaseReferences<
          _$AppDatabase,
          $LocalMistakeReportsTable,
          LocalMistakeReport
        >,
      ),
      LocalMistakeReport,
      PrefetchHooks Function()
    >;
typedef $$VerifiedLinksTableCreateCompanionBuilder =
    VerifiedLinksCompanion Function({
      required String id,
      required String fromId,
      required String toId,
      required String relation,
      required String sourceName,
      Value<String?> sourceUrl,
      Value<bool> verifiedByAdmin,
      Value<DateTime?> verifiedAt,
      Value<int> rowid,
    });
typedef $$VerifiedLinksTableUpdateCompanionBuilder =
    VerifiedLinksCompanion Function({
      Value<String> id,
      Value<String> fromId,
      Value<String> toId,
      Value<String> relation,
      Value<String> sourceName,
      Value<String?> sourceUrl,
      Value<bool> verifiedByAdmin,
      Value<DateTime?> verifiedAt,
      Value<int> rowid,
    });

class $$VerifiedLinksTableFilterComposer
    extends Composer<_$AppDatabase, $VerifiedLinksTable> {
  $$VerifiedLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromId => $composableBuilder(
    column: $table.fromId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toId => $composableBuilder(
    column: $table.toId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relation => $composableBuilder(
    column: $table.relation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get verifiedByAdmin => $composableBuilder(
    column: $table.verifiedByAdmin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VerifiedLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $VerifiedLinksTable> {
  $$VerifiedLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromId => $composableBuilder(
    column: $table.fromId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toId => $composableBuilder(
    column: $table.toId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relation => $composableBuilder(
    column: $table.relation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get verifiedByAdmin => $composableBuilder(
    column: $table.verifiedByAdmin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VerifiedLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $VerifiedLinksTable> {
  $$VerifiedLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fromId =>
      $composableBuilder(column: $table.fromId, builder: (column) => column);

  GeneratedColumn<String> get toId =>
      $composableBuilder(column: $table.toId, builder: (column) => column);

  GeneratedColumn<String> get relation =>
      $composableBuilder(column: $table.relation, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<bool> get verifiedByAdmin => $composableBuilder(
    column: $table.verifiedByAdmin,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => column,
  );
}

class $$VerifiedLinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VerifiedLinksTable,
          VerifiedLink,
          $$VerifiedLinksTableFilterComposer,
          $$VerifiedLinksTableOrderingComposer,
          $$VerifiedLinksTableAnnotationComposer,
          $$VerifiedLinksTableCreateCompanionBuilder,
          $$VerifiedLinksTableUpdateCompanionBuilder,
          (
            VerifiedLink,
            BaseReferences<_$AppDatabase, $VerifiedLinksTable, VerifiedLink>,
          ),
          VerifiedLink,
          PrefetchHooks Function()
        > {
  $$VerifiedLinksTableTableManager(_$AppDatabase db, $VerifiedLinksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VerifiedLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VerifiedLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VerifiedLinksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> fromId = const Value.absent(),
                Value<String> toId = const Value.absent(),
                Value<String> relation = const Value.absent(),
                Value<String> sourceName = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<bool> verifiedByAdmin = const Value.absent(),
                Value<DateTime?> verifiedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VerifiedLinksCompanion(
                id: id,
                fromId: fromId,
                toId: toId,
                relation: relation,
                sourceName: sourceName,
                sourceUrl: sourceUrl,
                verifiedByAdmin: verifiedByAdmin,
                verifiedAt: verifiedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String fromId,
                required String toId,
                required String relation,
                required String sourceName,
                Value<String?> sourceUrl = const Value.absent(),
                Value<bool> verifiedByAdmin = const Value.absent(),
                Value<DateTime?> verifiedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VerifiedLinksCompanion.insert(
                id: id,
                fromId: fromId,
                toId: toId,
                relation: relation,
                sourceName: sourceName,
                sourceUrl: sourceUrl,
                verifiedByAdmin: verifiedByAdmin,
                verifiedAt: verifiedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VerifiedLinksTable, VerifiedLink>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VerifiedLinksTable,
                    VerifiedLink
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VerifiedLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VerifiedLinksTable,
      VerifiedLink,
      $$VerifiedLinksTableFilterComposer,
      $$VerifiedLinksTableOrderingComposer,
      $$VerifiedLinksTableAnnotationComposer,
      $$VerifiedLinksTableCreateCompanionBuilder,
      $$VerifiedLinksTableUpdateCompanionBuilder,
      (
        VerifiedLink,
        BaseReferences<_$AppDatabase, $VerifiedLinksTable, VerifiedLink>,
      ),
      VerifiedLink,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BookmarksTableTableManager get bookmarks =>
      $$BookmarksTableTableManager(_db, _db.bookmarks);
  $$ReadingPositionsTableTableManager get readingPositions =>
      $$ReadingPositionsTableTableManager(_db, _db.readingPositions);
  $$LocalMistakeReportsTableTableManager get localMistakeReports =>
      $$LocalMistakeReportsTableTableManager(_db, _db.localMistakeReports);
  $$VerifiedLinksTableTableManager get verifiedLinks =>
      $$VerifiedLinksTableTableManager(_db, _db.verifiedLinks);
}
