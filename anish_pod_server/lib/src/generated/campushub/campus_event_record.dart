/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:anish_pod_server/src/generated/protocol.dart' as _i26ftpj4;
import 'package:serverpod/serverpod.dart' as _is;
import '../campushub/event_schedule_entry.dart' as _i5vbxxdq;

/// A college event or student opportunity stored in PostgreSQL.
abstract class CampusEventRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusEventRecord._({
    this.id,
    required this.title,
    required this.organizingCollege,
    required this.city,
    required this.categorySlug,
    required this.eventDate,
    required this.registrationDeadline,
    required this.mode,
    required this.venue,
    required this.shortTagline,
    required this.description,
    required this.eligibility,
    required this.prizeInfo,
    required this.schedule,
    required this.registrationUrl,
    required this.bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  }) : isFeatured = isFeatured ?? false,
       isTrending = isTrending ?? false,
       isSampleData = isSampleData ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CampusEventRecord({
    int? id,
    required String title,
    required String organizingCollege,
    required String city,
    required String categorySlug,
    required DateTime eventDate,
    required DateTime registrationDeadline,
    required String mode,
    required String venue,
    required String shortTagline,
    required String description,
    required String eligibility,
    required String prizeInfo,
    required List<_i5vbxxdq.EventScheduleEntry> schedule,
    required String registrationUrl,
    required int bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  }) = _CampusEventRecordImpl;

  factory CampusEventRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusEventRecord(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      organizingCollege: jsonSerialization['organizingCollege'] as String,
      city: jsonSerialization['city'] as String,
      categorySlug: jsonSerialization['categorySlug'] as String,
      eventDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['eventDate'],
      ),
      registrationDeadline: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['registrationDeadline'],
      ),
      mode: jsonSerialization['mode'] as String,
      venue: jsonSerialization['venue'] as String,
      shortTagline: jsonSerialization['shortTagline'] as String,
      description: jsonSerialization['description'] as String,
      eligibility: jsonSerialization['eligibility'] as String,
      prizeInfo: jsonSerialization['prizeInfo'] as String,
      schedule: _i26ftpj4.Protocol()
          .deserialize<List<_i5vbxxdq.EventScheduleEntry>>(
            jsonSerialization['schedule'],
          ),
      registrationUrl: jsonSerialization['registrationUrl'] as String,
      bannerSeed: jsonSerialization['bannerSeed'] as int,
      isFeatured: jsonSerialization['isFeatured'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isFeatured']),
      isTrending: jsonSerialization['isTrending'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isTrending']),
      isSampleData: jsonSerialization['isSampleData'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSampleData']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CampusEventRecordTable();

  static const db = CampusEventRecordRepository._();

  @override
  int? id;

  String title;

  String organizingCollege;

  String city;

  String categorySlug;

  DateTime eventDate;

  DateTime registrationDeadline;

  String mode;

  String venue;

  String shortTagline;

  String description;

  String eligibility;

  String prizeInfo;

  List<_i5vbxxdq.EventScheduleEntry> schedule;

  String registrationUrl;

  int bannerSeed;

  bool isFeatured;

  bool isTrending;

  bool isSampleData;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusEventRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusEventRecord copyWith({
    int? id,
    String? title,
    String? organizingCollege,
    String? city,
    String? categorySlug,
    DateTime? eventDate,
    DateTime? registrationDeadline,
    String? mode,
    String? venue,
    String? shortTagline,
    String? description,
    String? eligibility,
    String? prizeInfo,
    List<_i5vbxxdq.EventScheduleEntry>? schedule,
    String? registrationUrl,
    int? bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusEventRecord',
      if (id != null) 'id': id,
      'title': title,
      'organizingCollege': organizingCollege,
      'city': city,
      'categorySlug': categorySlug,
      'eventDate': eventDate.toJson(),
      'registrationDeadline': registrationDeadline.toJson(),
      'mode': mode,
      'venue': venue,
      'shortTagline': shortTagline,
      'description': description,
      'eligibility': eligibility,
      'prizeInfo': prizeInfo,
      'schedule': schedule.toJson(valueToJson: (v) => v.toJson()),
      'registrationUrl': registrationUrl,
      'bannerSeed': bannerSeed,
      'isFeatured': isFeatured,
      'isTrending': isTrending,
      'isSampleData': isSampleData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusEventRecord',
      if (id != null) 'id': id,
      'title': title,
      'organizingCollege': organizingCollege,
      'city': city,
      'categorySlug': categorySlug,
      'eventDate': eventDate.toJson(),
      'registrationDeadline': registrationDeadline.toJson(),
      'mode': mode,
      'venue': venue,
      'shortTagline': shortTagline,
      'description': description,
      'eligibility': eligibility,
      'prizeInfo': prizeInfo,
      'schedule': schedule.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'registrationUrl': registrationUrl,
      'bannerSeed': bannerSeed,
      'isFeatured': isFeatured,
      'isTrending': isTrending,
      'isSampleData': isSampleData,
      'createdAt': createdAt.toJson(),
    };
  }

  static CampusEventRecordInclude include() {
    return CampusEventRecordInclude._();
  }

  static CampusEventRecordIncludeList includeList({
    _is.WhereExpressionBuilder<CampusEventRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusEventRecordTable>? orderBy,
    _is.OrderByListBuilder<CampusEventRecordTable>? orderByList,
    CampusEventRecordInclude? include,
  }) {
    return CampusEventRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusEventRecord.t),
      orderByList: orderByList?.call(CampusEventRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusEventRecordImpl extends CampusEventRecord {
  _CampusEventRecordImpl({
    int? id,
    required String title,
    required String organizingCollege,
    required String city,
    required String categorySlug,
    required DateTime eventDate,
    required DateTime registrationDeadline,
    required String mode,
    required String venue,
    required String shortTagline,
    required String description,
    required String eligibility,
    required String prizeInfo,
    required List<_i5vbxxdq.EventScheduleEntry> schedule,
    required String registrationUrl,
    required int bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  }) : super._(
         id: id,
         title: title,
         organizingCollege: organizingCollege,
         city: city,
         categorySlug: categorySlug,
         eventDate: eventDate,
         registrationDeadline: registrationDeadline,
         mode: mode,
         venue: venue,
         shortTagline: shortTagline,
         description: description,
         eligibility: eligibility,
         prizeInfo: prizeInfo,
         schedule: schedule,
         registrationUrl: registrationUrl,
         bannerSeed: bannerSeed,
         isFeatured: isFeatured,
         isTrending: isTrending,
         isSampleData: isSampleData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusEventRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusEventRecord copyWith({
    Object? id = _Undefined,
    String? title,
    String? organizingCollege,
    String? city,
    String? categorySlug,
    DateTime? eventDate,
    DateTime? registrationDeadline,
    String? mode,
    String? venue,
    String? shortTagline,
    String? description,
    String? eligibility,
    String? prizeInfo,
    List<_i5vbxxdq.EventScheduleEntry>? schedule,
    String? registrationUrl,
    int? bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  }) {
    return CampusEventRecord(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      organizingCollege: organizingCollege ?? this.organizingCollege,
      city: city ?? this.city,
      categorySlug: categorySlug ?? this.categorySlug,
      eventDate: eventDate ?? this.eventDate,
      registrationDeadline: registrationDeadline ?? this.registrationDeadline,
      mode: mode ?? this.mode,
      venue: venue ?? this.venue,
      shortTagline: shortTagline ?? this.shortTagline,
      description: description ?? this.description,
      eligibility: eligibility ?? this.eligibility,
      prizeInfo: prizeInfo ?? this.prizeInfo,
      schedule: schedule ?? this.schedule.map((e0) => e0.copyWith()).toList(),
      registrationUrl: registrationUrl ?? this.registrationUrl,
      bannerSeed: bannerSeed ?? this.bannerSeed,
      isFeatured: isFeatured ?? this.isFeatured,
      isTrending: isTrending ?? this.isTrending,
      isSampleData: isSampleData ?? this.isSampleData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CampusEventRecordUpdateTable
    extends _is.UpdateTable<CampusEventRecordTable> {
  CampusEventRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> organizingCollege(String value) =>
      _is.ColumnValue(
        table.organizingCollege,
        value,
      );

  _is.ColumnValue<String, String> city(String value) => _is.ColumnValue(
    table.city,
    value,
  );

  _is.ColumnValue<String, String> categorySlug(String value) => _is.ColumnValue(
    table.categorySlug,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> eventDate(DateTime value) =>
      _is.ColumnValue(
        table.eventDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> registrationDeadline(DateTime value) =>
      _is.ColumnValue(
        table.registrationDeadline,
        value,
      );

  _is.ColumnValue<String, String> mode(String value) => _is.ColumnValue(
    table.mode,
    value,
  );

  _is.ColumnValue<String, String> venue(String value) => _is.ColumnValue(
    table.venue,
    value,
  );

  _is.ColumnValue<String, String> shortTagline(String value) => _is.ColumnValue(
    table.shortTagline,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> eligibility(String value) => _is.ColumnValue(
    table.eligibility,
    value,
  );

  _is.ColumnValue<String, String> prizeInfo(String value) => _is.ColumnValue(
    table.prizeInfo,
    value,
  );

  _is.ColumnValue<
    List<_i5vbxxdq.EventScheduleEntry>,
    List<_i5vbxxdq.EventScheduleEntry>
  >
  schedule(List<_i5vbxxdq.EventScheduleEntry> value) => _is.ColumnValue(
    table.schedule,
    value,
  );

  _is.ColumnValue<String, String> registrationUrl(String value) =>
      _is.ColumnValue(
        table.registrationUrl,
        value,
      );

  _is.ColumnValue<int, int> bannerSeed(int value) => _is.ColumnValue(
    table.bannerSeed,
    value,
  );

  _is.ColumnValue<bool, bool> isFeatured(bool value) => _is.ColumnValue(
    table.isFeatured,
    value,
  );

  _is.ColumnValue<bool, bool> isTrending(bool value) => _is.ColumnValue(
    table.isTrending,
    value,
  );

  _is.ColumnValue<bool, bool> isSampleData(bool value) => _is.ColumnValue(
    table.isSampleData,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CampusEventRecordTable extends _is.Table<int?> {
  CampusEventRecordTable({super.tableRelation})
    : super(tableName: 'campus_event') {
    updateTable = CampusEventRecordUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    organizingCollege = _is.ColumnString(
      'organizingCollege',
      this,
    );
    city = _is.ColumnString(
      'city',
      this,
    );
    categorySlug = _is.ColumnString(
      'categorySlug',
      this,
    );
    eventDate = _is.ColumnDateTime(
      'eventDate',
      this,
    );
    registrationDeadline = _is.ColumnDateTime(
      'registrationDeadline',
      this,
    );
    mode = _is.ColumnString(
      'mode',
      this,
    );
    venue = _is.ColumnString(
      'venue',
      this,
    );
    shortTagline = _is.ColumnString(
      'shortTagline',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    eligibility = _is.ColumnString(
      'eligibility',
      this,
    );
    prizeInfo = _is.ColumnString(
      'prizeInfo',
      this,
    );
    schedule = _is.ColumnSerializable<List<_i5vbxxdq.EventScheduleEntry>>(
      'schedule',
      this,
    );
    registrationUrl = _is.ColumnString(
      'registrationUrl',
      this,
    );
    bannerSeed = _is.ColumnInt(
      'bannerSeed',
      this,
    );
    isFeatured = _is.ColumnBool(
      'isFeatured',
      this,
      hasDefault: true,
    );
    isTrending = _is.ColumnBool(
      'isTrending',
      this,
      hasDefault: true,
    );
    isSampleData = _is.ColumnBool(
      'isSampleData',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CampusEventRecordUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString organizingCollege;

  late final _is.ColumnString city;

  late final _is.ColumnString categorySlug;

  late final _is.ColumnDateTime eventDate;

  late final _is.ColumnDateTime registrationDeadline;

  late final _is.ColumnString mode;

  late final _is.ColumnString venue;

  late final _is.ColumnString shortTagline;

  late final _is.ColumnString description;

  late final _is.ColumnString eligibility;

  late final _is.ColumnString prizeInfo;

  late final _is.ColumnSerializable<List<_i5vbxxdq.EventScheduleEntry>>
  schedule;

  late final _is.ColumnString registrationUrl;

  late final _is.ColumnInt bannerSeed;

  late final _is.ColumnBool isFeatured;

  late final _is.ColumnBool isTrending;

  late final _is.ColumnBool isSampleData;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    organizingCollege,
    city,
    categorySlug,
    eventDate,
    registrationDeadline,
    mode,
    venue,
    shortTagline,
    description,
    eligibility,
    prizeInfo,
    schedule,
    registrationUrl,
    bannerSeed,
    isFeatured,
    isTrending,
    isSampleData,
    createdAt,
  ];
}

class CampusEventRecordInclude extends _is.IncludeObject {
  CampusEventRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusEventRecord.t;
}

class CampusEventRecordIncludeList extends _is.IncludeList {
  CampusEventRecordIncludeList._({
    _is.WhereExpressionBuilder<CampusEventRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusEventRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusEventRecord.t;
}

class CampusEventRecordRepository {
  const CampusEventRecordRepository._();

  /// Returns a list of [CampusEventRecord]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CampusEventRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusEventRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusEventRecordTable>? orderBy,
    _is.OrderByListBuilder<CampusEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusEventRecord>(
      where: where?.call(CampusEventRecord.t),
      orderBy: orderBy?.call(CampusEventRecord.t),
      orderByList: orderByList?.call(CampusEventRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusEventRecord]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `CampusEventRecord.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<CampusEventRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusEventRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusEventRecordTable>? orderBy,
    _is.OrderByListBuilder<CampusEventRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusEventRecord>(
      where: where?.call(CampusEventRecord.t),
      orderBy: orderBy?.call(CampusEventRecord.t),
      orderByList: orderByList?.call(CampusEventRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusEventRecord] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CampusEventRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusEventRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusEventRecordTable>? orderBy,
    _is.OrderByListBuilder<CampusEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusEventRecord>(
      where: where?.call(CampusEventRecord.t),
      orderBy: orderBy?.call(CampusEventRecord.t),
      orderByList: orderByList?.call(CampusEventRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusEventRecord] by its [id] or null if no such row exists.
  Future<CampusEventRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusEventRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusEventRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusEventRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusEventRecord>> insert(
    _is.DatabaseSession session,
    List<CampusEventRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusEventRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusEventRecord] and returns the inserted row.
  ///
  /// The returned [CampusEventRecord] will have its `id` field set.
  Future<CampusEventRecord> insertRow(
    _is.DatabaseSession session,
    CampusEventRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusEventRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusEventRecord]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [CampusEventRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusEventRecord>> upsert(
    _is.DatabaseSession session,
    List<CampusEventRecord> rows, {
    required _is.ColumnSelections<CampusEventRecordTable> conflictColumns,
    _is.ColumnSelections<CampusEventRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusEventRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusEventRecord>(
      rows,
      conflictColumns: conflictColumns(CampusEventRecord.t),
      updateColumns: updateColumns?.call(CampusEventRecord.t),
      updateWhere: updateWhere?.call(CampusEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusEventRecord] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [CampusEventRecord] will have its `id` field set.
  Future<CampusEventRecord?> upsertRow(
    _is.DatabaseSession session,
    CampusEventRecord row, {
    required _is.ColumnSelections<CampusEventRecordTable> conflictColumns,
    _is.ColumnSelections<CampusEventRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusEventRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusEventRecord>(
      row,
      conflictColumns: conflictColumns(CampusEventRecord.t),
      updateColumns: updateColumns?.call(CampusEventRecord.t),
      updateWhere: updateWhere?.call(CampusEventRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusEventRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusEventRecord>> update(
    _is.DatabaseSession session,
    List<CampusEventRecord> rows, {
    _is.ColumnSelections<CampusEventRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusEventRecord>(
      rows,
      columns: columns?.call(CampusEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusEventRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusEventRecord> updateRow(
    _is.DatabaseSession session,
    CampusEventRecord row, {
    _is.ColumnSelections<CampusEventRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusEventRecord>(
      row,
      columns: columns?.call(CampusEventRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusEventRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusEventRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusEventRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusEventRecord>(
      id,
      columnValues: columnValues(CampusEventRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusEventRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusEventRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusEventRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CampusEventRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusEventRecordTable>? orderBy,
    _is.OrderByListBuilder<CampusEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusEventRecord>(
      columnValues: columnValues(CampusEventRecord.t.updateTable),
      where: where(CampusEventRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusEventRecord.t),
      orderByList: orderByList?.call(CampusEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusEventRecord]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusEventRecord>> delete(
    _is.DatabaseSession session,
    List<CampusEventRecord> rows, {
    _is.OrderByBuilder<CampusEventRecordTable>? orderBy,
    _is.OrderByListBuilder<CampusEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusEventRecord>(
      rows,
      orderBy: orderBy?.call(CampusEventRecord.t),
      orderByList: orderByList?.call(CampusEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusEventRecord].
  Future<CampusEventRecord> deleteRow(
    _is.DatabaseSession session,
    CampusEventRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusEventRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusEventRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusEventRecordTable> where,
    _is.OrderByBuilder<CampusEventRecordTable>? orderBy,
    _is.OrderByListBuilder<CampusEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusEventRecord>(
      where: where(CampusEventRecord.t),
      orderBy: orderBy?.call(CampusEventRecord.t),
      orderByList: orderByList?.call(CampusEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusEventRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusEventRecord>(
      where: where?.call(CampusEventRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusEventRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusEventRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusEventRecord>(
      where: where(CampusEventRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
