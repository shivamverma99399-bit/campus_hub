/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:anish_pod_server/src/generated/protocol.dart' as _i26ftpj4;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;

/// Student profile metadata linked to a Serverpod AuthUser.
abstract class StudentProfileRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudentProfileRecord._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fullName,
    required this.collegeName,
    required this.degreeAndYear,
    required this.city,
    required this.email,
    required this.interests,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  factory StudentProfileRecord({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String collegeName,
    required String degreeAndYear,
    required String city,
    required String email,
    required List<String> interests,
    DateTime? updatedAt,
  }) = _StudentProfileRecordImpl;

  factory StudentProfileRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StudentProfileRecord(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i26ftpj4.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      collegeName: jsonSerialization['collegeName'] as String,
      degreeAndYear: jsonSerialization['degreeAndYear'] as String,
      city: jsonSerialization['city'] as String,
      email: jsonSerialization['email'] as String,
      interests: _i26ftpj4.Protocol().deserialize<List<String>>(
        jsonSerialization['interests'],
      ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = StudentProfileRecordTable();

  static const db = StudentProfileRecordRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  String fullName;

  String collegeName;

  String degreeAndYear;

  String city;

  String email;

  List<String> interests;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudentProfileRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudentProfileRecord copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedStudentProfileRecord$authUser(),
    String? fullName,
    String? collegeName,
    String? degreeAndYear,
    String? city,
    String? email,
    List<String>? interests,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfileRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'collegeName': collegeName,
      'degreeAndYear': degreeAndYear,
      'city': city,
      'email': email,
      'interests': interests.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentProfileRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'collegeName': collegeName,
      'degreeAndYear': degreeAndYear,
      'city': city,
      'email': email,
      'interests': interests.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static StudentProfileRecordInclude include({
    _iacs.AuthUserInclude? authUser,
  }) {
    return StudentProfileRecordInclude._(authUser: authUser);
  }

  static StudentProfileRecordIncludeList includeList({
    _is.WhereExpressionBuilder<StudentProfileRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentProfileRecordTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileRecordTable>? orderByList,
    StudentProfileRecordInclude? include,
  }) {
    return StudentProfileRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentProfileRecord.t),
      orderByList: orderByList?.call(StudentProfileRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStudentProfileRecord$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedStudentProfileRecord$authUser();
}

class _StudentProfileRecordImpl extends StudentProfileRecord {
  _StudentProfileRecordImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String collegeName,
    required String degreeAndYear,
    required String city,
    required String email,
    required List<String> interests,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         collegeName: collegeName,
         degreeAndYear: degreeAndYear,
         city: city,
         email: email,
         interests: interests,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StudentProfileRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudentProfileRecord copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedStudentProfileRecord$authUser(),
    String? fullName,
    String? collegeName,
    String? degreeAndYear,
    String? city,
    String? email,
    List<String>? interests,
    DateTime? updatedAt,
  }) {
    return StudentProfileRecord(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      collegeName: collegeName ?? this.collegeName,
      degreeAndYear: degreeAndYear ?? this.degreeAndYear,
      city: city ?? this.city,
      email: email ?? this.email,
      interests: interests ?? this.interests.map((e0) => e0).toList(),
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class StudentProfileRecordUpdateTable
    extends _is.UpdateTable<StudentProfileRecordTable> {
  StudentProfileRecordUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> collegeName(String value) => _is.ColumnValue(
    table.collegeName,
    value,
  );

  _is.ColumnValue<String, String> degreeAndYear(String value) =>
      _is.ColumnValue(
        table.degreeAndYear,
        value,
      );

  _is.ColumnValue<String, String> city(String value) => _is.ColumnValue(
    table.city,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> interests(List<String> value) =>
      _is.ColumnValue(
        table.interests,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class StudentProfileRecordTable extends _is.Table<int?> {
  StudentProfileRecordTable({super.tableRelation})
    : super(tableName: 'student_profile') {
    updateTable = StudentProfileRecordUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    collegeName = _is.ColumnString(
      'collegeName',
      this,
    );
    degreeAndYear = _is.ColumnString(
      'degreeAndYear',
      this,
    );
    city = _is.ColumnString(
      'city',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    interests = _is.ColumnSerializable<List<String>>(
      'interests',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final StudentProfileRecordUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString fullName;

  late final _is.ColumnString collegeName;

  late final _is.ColumnString degreeAndYear;

  late final _is.ColumnString city;

  late final _is.ColumnString email;

  late final _is.ColumnSerializable<List<String>> interests;

  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: StudentProfileRecord.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    fullName,
    collegeName,
    degreeAndYear,
    city,
    email,
    interests,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class StudentProfileRecordInclude extends _is.IncludeObject {
  StudentProfileRecordInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => StudentProfileRecord.t;
}

class StudentProfileRecordIncludeList extends _is.IncludeList {
  StudentProfileRecordIncludeList._({
    _is.WhereExpressionBuilder<StudentProfileRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudentProfileRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudentProfileRecord.t;
}

class StudentProfileRecordRepository {
  const StudentProfileRecordRepository._();

  final attachRow = const StudentProfileRecordAttachRowRepository._();

  /// Returns a list of [StudentProfileRecord]s matching the given query parameters.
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
  Future<List<StudentProfileRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentProfileRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentProfileRecordTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileRecordTable>? orderByList,
    _is.Transaction? transaction,
    StudentProfileRecordInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudentProfileRecord>(
      where: where?.call(StudentProfileRecord.t),
      orderBy: orderBy?.call(StudentProfileRecord.t),
      orderByList: orderByList?.call(StudentProfileRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudentProfileRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StudentProfileRecord.t`.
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
  _ida.Stream<List<StudentProfileRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentProfileRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentProfileRecordTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileRecordTable>? orderByList,
    StudentProfileRecordInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudentProfileRecord>(
      where: where?.call(StudentProfileRecord.t),
      orderBy: orderBy?.call(StudentProfileRecord.t),
      orderByList: orderByList?.call(StudentProfileRecord.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudentProfileRecord] matching the given query parameters.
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
  Future<StudentProfileRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentProfileRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<StudentProfileRecordTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileRecordTable>? orderByList,
    _is.Transaction? transaction,
    StudentProfileRecordInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudentProfileRecord>(
      where: where?.call(StudentProfileRecord.t),
      orderBy: orderBy?.call(StudentProfileRecord.t),
      orderByList: orderByList?.call(StudentProfileRecord.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudentProfileRecord] by its [id] or null if no such row exists.
  Future<StudentProfileRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    StudentProfileRecordInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudentProfileRecord>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudentProfileRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [StudentProfileRecord]s will have their `id` fields set.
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
  Future<List<StudentProfileRecord>> insert(
    _is.DatabaseSession session,
    List<StudentProfileRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudentProfileRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudentProfileRecord] and returns the inserted row.
  ///
  /// The returned [StudentProfileRecord] will have its `id` field set.
  Future<StudentProfileRecord> insertRow(
    _is.DatabaseSession session,
    StudentProfileRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudentProfileRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudentProfileRecord]s in the list and returns the resulting rows.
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
  /// The returned [StudentProfileRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentProfileRecord>> upsert(
    _is.DatabaseSession session,
    List<StudentProfileRecord> rows, {
    required _is.ColumnSelections<StudentProfileRecordTable> conflictColumns,
    _is.ColumnSelections<StudentProfileRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<StudentProfileRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudentProfileRecord>(
      rows,
      conflictColumns: conflictColumns(StudentProfileRecord.t),
      updateColumns: updateColumns?.call(StudentProfileRecord.t),
      updateWhere: updateWhere?.call(StudentProfileRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudentProfileRecord] and returns the resulting row.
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
  /// The returned [StudentProfileRecord] will have its `id` field set.
  Future<StudentProfileRecord?> upsertRow(
    _is.DatabaseSession session,
    StudentProfileRecord row, {
    required _is.ColumnSelections<StudentProfileRecordTable> conflictColumns,
    _is.ColumnSelections<StudentProfileRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<StudentProfileRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudentProfileRecord>(
      row,
      conflictColumns: conflictColumns(StudentProfileRecord.t),
      updateColumns: updateColumns?.call(StudentProfileRecord.t),
      updateWhere: updateWhere?.call(StudentProfileRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudentProfileRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentProfileRecord>> update(
    _is.DatabaseSession session,
    List<StudentProfileRecord> rows, {
    _is.ColumnSelections<StudentProfileRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudentProfileRecord>(
      rows,
      columns: columns?.call(StudentProfileRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudentProfileRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudentProfileRecord> updateRow(
    _is.DatabaseSession session,
    StudentProfileRecord row, {
    _is.ColumnSelections<StudentProfileRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudentProfileRecord>(
      row,
      columns: columns?.call(StudentProfileRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudentProfileRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudentProfileRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudentProfileRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudentProfileRecord>(
      id,
      columnValues: columnValues(StudentProfileRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudentProfileRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentProfileRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudentProfileRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<StudentProfileRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentProfileRecordTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudentProfileRecord>(
      columnValues: columnValues(StudentProfileRecord.t.updateTable),
      where: where(StudentProfileRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentProfileRecord.t),
      orderByList: orderByList?.call(StudentProfileRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudentProfileRecord]s in the list and returns the deleted rows.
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
  Future<List<StudentProfileRecord>> delete(
    _is.DatabaseSession session,
    List<StudentProfileRecord> rows, {
    _is.OrderByBuilder<StudentProfileRecordTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudentProfileRecord>(
      rows,
      orderBy: orderBy?.call(StudentProfileRecord.t),
      orderByList: orderByList?.call(StudentProfileRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudentProfileRecord].
  Future<StudentProfileRecord> deleteRow(
    _is.DatabaseSession session,
    StudentProfileRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudentProfileRecord>(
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
  Future<List<StudentProfileRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudentProfileRecordTable> where,
    _is.OrderByBuilder<StudentProfileRecordTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudentProfileRecord>(
      where: where(StudentProfileRecord.t),
      orderBy: orderBy?.call(StudentProfileRecord.t),
      orderByList: orderByList?.call(StudentProfileRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentProfileRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudentProfileRecord>(
      where: where?.call(StudentProfileRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudentProfileRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudentProfileRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudentProfileRecord>(
      where: where(StudentProfileRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StudentProfileRecordAttachRowRepository {
  const StudentProfileRecordAttachRowRepository._();

  /// Creates a relation between the given [StudentProfileRecord] and [AuthUser]
  /// by setting the [StudentProfileRecord]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    StudentProfileRecord studentProfileRecord,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (studentProfileRecord.id == null) {
      throw ArgumentError.notNull('studentProfileRecord.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $studentProfileRecord = studentProfileRecord.copyWith(
      authUserId: authUser.id,
    );
    await session.db.updateRow<StudentProfileRecord>(
      $studentProfileRecord,
      columns: [StudentProfileRecord.t.authUserId],
      transaction: transaction,
    );
  }
}
