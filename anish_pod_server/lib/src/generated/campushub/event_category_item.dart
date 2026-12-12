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
import 'package:serverpod/serverpod.dart' as _is;

/// An event category supported by CampusHub.
abstract class EventCategoryItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  EventCategoryItem._({
    this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.sortOrder,
  });

  factory EventCategoryItem({
    int? id,
    required String slug,
    required String name,
    required String description,
    required int sortOrder,
  }) = _EventCategoryItemImpl;

  factory EventCategoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventCategoryItem(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  static final t = EventCategoryItemTable();

  static const db = EventCategoryItemRepository._();

  @override
  int? id;

  /// URL-safe identifier (e.g. hackathons, college-fests).
  String slug;

  /// Display name shown in UI filters and badges.
  String name;

  /// Short summary of opportunities in this category.
  String description;

  /// Display ordering index.
  int sortOrder;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EventCategoryItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventCategoryItem copyWith({
    int? id,
    String? slug,
    String? name,
    String? description,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventCategoryItem',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventCategoryItem',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'sortOrder': sortOrder,
    };
  }

  static EventCategoryItemInclude include() {
    return EventCategoryItemInclude._();
  }

  static EventCategoryItemIncludeList includeList({
    _is.WhereExpressionBuilder<EventCategoryItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventCategoryItemTable>? orderBy,
    _is.OrderByListBuilder<EventCategoryItemTable>? orderByList,
    EventCategoryItemInclude? include,
  }) {
    return EventCategoryItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventCategoryItem.t),
      orderByList: orderByList?.call(EventCategoryItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventCategoryItemImpl extends EventCategoryItem {
  _EventCategoryItemImpl({
    int? id,
    required String slug,
    required String name,
    required String description,
    required int sortOrder,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         description: description,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [EventCategoryItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventCategoryItem copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? description,
    int? sortOrder,
  }) {
    return EventCategoryItem(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

class EventCategoryItemUpdateTable
    extends _is.UpdateTable<EventCategoryItemTable> {
  EventCategoryItemUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
    value,
  );
}

class EventCategoryItemTable extends _is.Table<int?> {
  EventCategoryItemTable({super.tableRelation})
    : super(tableName: 'event_category') {
    updateTable = EventCategoryItemUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
      this,
    );
  }

  late final EventCategoryItemUpdateTable updateTable;

  /// URL-safe identifier (e.g. hackathons, college-fests).
  late final _is.ColumnString slug;

  /// Display name shown in UI filters and badges.
  late final _is.ColumnString name;

  /// Short summary of opportunities in this category.
  late final _is.ColumnString description;

  /// Display ordering index.
  late final _is.ColumnInt sortOrder;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    name,
    description,
    sortOrder,
  ];
}

class EventCategoryItemInclude extends _is.IncludeObject {
  EventCategoryItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => EventCategoryItem.t;
}

class EventCategoryItemIncludeList extends _is.IncludeList {
  EventCategoryItemIncludeList._({
    _is.WhereExpressionBuilder<EventCategoryItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventCategoryItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EventCategoryItem.t;
}

class EventCategoryItemRepository {
  const EventCategoryItemRepository._();

  /// Returns a list of [EventCategoryItem]s matching the given query parameters.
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
  Future<List<EventCategoryItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventCategoryItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventCategoryItemTable>? orderBy,
    _is.OrderByListBuilder<EventCategoryItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventCategoryItem>(
      where: where?.call(EventCategoryItem.t),
      orderBy: orderBy?.call(EventCategoryItem.t),
      orderByList: orderByList?.call(EventCategoryItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EventCategoryItem]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `EventCategoryItem.t`.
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
  _ida.Stream<List<EventCategoryItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventCategoryItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventCategoryItemTable>? orderBy,
    _is.OrderByListBuilder<EventCategoryItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EventCategoryItem>(
      where: where?.call(EventCategoryItem.t),
      orderBy: orderBy?.call(EventCategoryItem.t),
      orderByList: orderByList?.call(EventCategoryItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EventCategoryItem] matching the given query parameters.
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
  Future<EventCategoryItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventCategoryItemTable>? where,
    int? offset,
    _is.OrderByBuilder<EventCategoryItemTable>? orderBy,
    _is.OrderByListBuilder<EventCategoryItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventCategoryItem>(
      where: where?.call(EventCategoryItem.t),
      orderBy: orderBy?.call(EventCategoryItem.t),
      orderByList: orderByList?.call(EventCategoryItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventCategoryItem] by its [id] or null if no such row exists.
  Future<EventCategoryItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventCategoryItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventCategoryItem]s in the list and returns the inserted rows.
  ///
  /// The returned [EventCategoryItem]s will have their `id` fields set.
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
  Future<List<EventCategoryItem>> insert(
    _is.DatabaseSession session,
    List<EventCategoryItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventCategoryItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventCategoryItem] and returns the inserted row.
  ///
  /// The returned [EventCategoryItem] will have its `id` field set.
  Future<EventCategoryItem> insertRow(
    _is.DatabaseSession session,
    EventCategoryItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventCategoryItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventCategoryItem]s in the list and returns the resulting rows.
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
  /// The returned [EventCategoryItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventCategoryItem>> upsert(
    _is.DatabaseSession session,
    List<EventCategoryItem> rows, {
    required _is.ColumnSelections<EventCategoryItemTable> conflictColumns,
    _is.ColumnSelections<EventCategoryItemTable>? updateColumns,
    _is.WhereExpressionBuilder<EventCategoryItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventCategoryItem>(
      rows,
      conflictColumns: conflictColumns(EventCategoryItem.t),
      updateColumns: updateColumns?.call(EventCategoryItem.t),
      updateWhere: updateWhere?.call(EventCategoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventCategoryItem] and returns the resulting row.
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
  /// The returned [EventCategoryItem] will have its `id` field set.
  Future<EventCategoryItem?> upsertRow(
    _is.DatabaseSession session,
    EventCategoryItem row, {
    required _is.ColumnSelections<EventCategoryItemTable> conflictColumns,
    _is.ColumnSelections<EventCategoryItemTable>? updateColumns,
    _is.WhereExpressionBuilder<EventCategoryItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventCategoryItem>(
      row,
      conflictColumns: conflictColumns(EventCategoryItem.t),
      updateColumns: updateColumns?.call(EventCategoryItem.t),
      updateWhere: updateWhere?.call(EventCategoryItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventCategoryItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventCategoryItem>> update(
    _is.DatabaseSession session,
    List<EventCategoryItem> rows, {
    _is.ColumnSelections<EventCategoryItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventCategoryItem>(
      rows,
      columns: columns?.call(EventCategoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventCategoryItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventCategoryItem> updateRow(
    _is.DatabaseSession session,
    EventCategoryItem row, {
    _is.ColumnSelections<EventCategoryItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventCategoryItem>(
      row,
      columns: columns?.call(EventCategoryItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventCategoryItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventCategoryItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EventCategoryItemUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventCategoryItem>(
      id,
      columnValues: columnValues(EventCategoryItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventCategoryItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventCategoryItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventCategoryItemUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<EventCategoryItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventCategoryItemTable>? orderBy,
    _is.OrderByListBuilder<EventCategoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventCategoryItem>(
      columnValues: columnValues(EventCategoryItem.t.updateTable),
      where: where(EventCategoryItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventCategoryItem.t),
      orderByList: orderByList?.call(EventCategoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventCategoryItem]s in the list and returns the deleted rows.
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
  Future<List<EventCategoryItem>> delete(
    _is.DatabaseSession session,
    List<EventCategoryItem> rows, {
    _is.OrderByBuilder<EventCategoryItemTable>? orderBy,
    _is.OrderByListBuilder<EventCategoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventCategoryItem>(
      rows,
      orderBy: orderBy?.call(EventCategoryItem.t),
      orderByList: orderByList?.call(EventCategoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventCategoryItem].
  Future<EventCategoryItem> deleteRow(
    _is.DatabaseSession session,
    EventCategoryItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventCategoryItem>(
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
  Future<List<EventCategoryItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventCategoryItemTable> where,
    _is.OrderByBuilder<EventCategoryItemTable>? orderBy,
    _is.OrderByListBuilder<EventCategoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventCategoryItem>(
      where: where(EventCategoryItem.t),
      orderBy: orderBy?.call(EventCategoryItem.t),
      orderByList: orderByList?.call(EventCategoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventCategoryItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventCategoryItem>(
      where: where?.call(EventCategoryItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventCategoryItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventCategoryItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventCategoryItem>(
      where: where(EventCategoryItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
