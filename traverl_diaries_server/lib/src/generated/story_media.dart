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
import 'media_type.dart' as _irb89da8;

abstract class StoryMedia
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StoryMedia._({
    this.id,
    required this.storyId,
    required this.mediaType,
    required this.storagePath,
    this.caption,
    this.durationSeconds,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StoryMedia({
    int? id,
    required int storyId,
    required _irb89da8.MediaType mediaType,
    required String storagePath,
    String? caption,
    int? durationSeconds,
    DateTime? createdAt,
  }) = _StoryMediaImpl;

  factory StoryMedia.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoryMedia(
      id: jsonSerialization['id'] as int?,
      storyId: jsonSerialization['storyId'] as int,
      mediaType: _irb89da8.MediaType.fromJson(
        (jsonSerialization['mediaType'] as String),
      ),
      storagePath: jsonSerialization['storagePath'] as String,
      caption: jsonSerialization['caption'] as String?,
      durationSeconds: jsonSerialization['durationSeconds'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StoryMediaTable();

  static const db = StoryMediaRepository._();

  @override
  int? id;

  int storyId;

  _irb89da8.MediaType mediaType;

  String storagePath;

  String? caption;

  int? durationSeconds;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StoryMedia]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StoryMedia copyWith({
    int? id,
    int? storyId,
    _irb89da8.MediaType? mediaType,
    String? storagePath,
    String? caption,
    int? durationSeconds,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryMedia',
      if (id != null) 'id': id,
      'storyId': storyId,
      'mediaType': mediaType.toJson(),
      'storagePath': storagePath,
      if (caption != null) 'caption': caption,
      if (durationSeconds != null) 'durationSeconds': durationSeconds,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryMedia',
      if (id != null) 'id': id,
      'storyId': storyId,
      'mediaType': mediaType.toJson(),
      'storagePath': storagePath,
      if (caption != null) 'caption': caption,
      if (durationSeconds != null) 'durationSeconds': durationSeconds,
      'createdAt': createdAt.toJson(),
    };
  }

  static StoryMediaInclude include() {
    return StoryMediaInclude._();
  }

  static StoryMediaIncludeList includeList({
    _is.WhereExpressionBuilder<StoryMediaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryMediaTable>? orderBy,
    _is.OrderByListBuilder<StoryMediaTable>? orderByList,
    StoryMediaInclude? include,
  }) {
    return StoryMediaIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StoryMedia.t),
      orderByList: orderByList?.call(StoryMedia.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoryMediaImpl extends StoryMedia {
  _StoryMediaImpl({
    int? id,
    required int storyId,
    required _irb89da8.MediaType mediaType,
    required String storagePath,
    String? caption,
    int? durationSeconds,
    DateTime? createdAt,
  }) : super._(
         id: id,
         storyId: storyId,
         mediaType: mediaType,
         storagePath: storagePath,
         caption: caption,
         durationSeconds: durationSeconds,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StoryMedia]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StoryMedia copyWith({
    Object? id = _Undefined,
    int? storyId,
    _irb89da8.MediaType? mediaType,
    String? storagePath,
    Object? caption = _Undefined,
    Object? durationSeconds = _Undefined,
    DateTime? createdAt,
  }) {
    return StoryMedia(
      id: id is int? ? id : this.id,
      storyId: storyId ?? this.storyId,
      mediaType: mediaType ?? this.mediaType,
      storagePath: storagePath ?? this.storagePath,
      caption: caption is String? ? caption : this.caption,
      durationSeconds: durationSeconds is int?
          ? durationSeconds
          : this.durationSeconds,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StoryMediaUpdateTable extends _is.UpdateTable<StoryMediaTable> {
  StoryMediaUpdateTable(super.table);

  _is.ColumnValue<int, int> storyId(int value) => _is.ColumnValue(
    table.storyId,
    value,
  );

  _is.ColumnValue<_irb89da8.MediaType, _irb89da8.MediaType> mediaType(
    _irb89da8.MediaType value,
  ) => _is.ColumnValue(
    table.mediaType,
    value,
  );

  _is.ColumnValue<String, String> storagePath(String value) => _is.ColumnValue(
    table.storagePath,
    value,
  );

  _is.ColumnValue<String, String> caption(String? value) => _is.ColumnValue(
    table.caption,
    value,
  );

  _is.ColumnValue<int, int> durationSeconds(int? value) => _is.ColumnValue(
    table.durationSeconds,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StoryMediaTable extends _is.Table<int?> {
  StoryMediaTable({super.tableRelation}) : super(tableName: 'story_media') {
    updateTable = StoryMediaUpdateTable(this);
    storyId = _is.ColumnInt(
      'storyId',
      this,
    );
    mediaType = _is.ColumnEnum(
      'mediaType',
      this,
      _is.EnumSerialization.byName,
    );
    storagePath = _is.ColumnString(
      'storagePath',
      this,
    );
    caption = _is.ColumnString(
      'caption',
      this,
    );
    durationSeconds = _is.ColumnInt(
      'durationSeconds',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final StoryMediaUpdateTable updateTable;

  late final _is.ColumnInt storyId;

  late final _is.ColumnEnum<_irb89da8.MediaType> mediaType;

  late final _is.ColumnString storagePath;

  late final _is.ColumnString caption;

  late final _is.ColumnInt durationSeconds;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    storyId,
    mediaType,
    storagePath,
    caption,
    durationSeconds,
    createdAt,
  ];
}

class StoryMediaInclude extends _is.IncludeObject {
  StoryMediaInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StoryMedia.t;
}

class StoryMediaIncludeList extends _is.IncludeList {
  StoryMediaIncludeList._({
    _is.WhereExpressionBuilder<StoryMediaTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StoryMedia.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StoryMedia.t;
}

class StoryMediaRepository {
  const StoryMediaRepository._();

  /// Returns a list of [StoryMedia]s matching the given query parameters.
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
  Future<List<StoryMedia>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryMediaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryMediaTable>? orderBy,
    _is.OrderByListBuilder<StoryMediaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StoryMedia>(
      where: where?.call(StoryMedia.t),
      orderBy: orderBy?.call(StoryMedia.t),
      orderByList: orderByList?.call(StoryMedia.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StoryMedia]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StoryMedia.t`.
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
  _ida.Stream<List<StoryMedia>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryMediaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryMediaTable>? orderBy,
    _is.OrderByListBuilder<StoryMediaTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StoryMedia>(
      where: where?.call(StoryMedia.t),
      orderBy: orderBy?.call(StoryMedia.t),
      orderByList: orderByList?.call(StoryMedia.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StoryMedia] matching the given query parameters.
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
  Future<StoryMedia?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryMediaTable>? where,
    int? offset,
    _is.OrderByBuilder<StoryMediaTable>? orderBy,
    _is.OrderByListBuilder<StoryMediaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StoryMedia>(
      where: where?.call(StoryMedia.t),
      orderBy: orderBy?.call(StoryMedia.t),
      orderByList: orderByList?.call(StoryMedia.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StoryMedia] by its [id] or null if no such row exists.
  Future<StoryMedia?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StoryMedia>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StoryMedia]s in the list and returns the inserted rows.
  ///
  /// The returned [StoryMedia]s will have their `id` fields set.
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
  Future<List<StoryMedia>> insert(
    _is.DatabaseSession session,
    List<StoryMedia> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StoryMedia>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StoryMedia] and returns the inserted row.
  ///
  /// The returned [StoryMedia] will have its `id` field set.
  Future<StoryMedia> insertRow(
    _is.DatabaseSession session,
    StoryMedia row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StoryMedia>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StoryMedia]s in the list and returns the resulting rows.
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
  /// The returned [StoryMedia]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StoryMedia>> upsert(
    _is.DatabaseSession session,
    List<StoryMedia> rows, {
    required _is.ColumnSelections<StoryMediaTable> conflictColumns,
    _is.ColumnSelections<StoryMediaTable>? updateColumns,
    _is.WhereExpressionBuilder<StoryMediaTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StoryMedia>(
      rows,
      conflictColumns: conflictColumns(StoryMedia.t),
      updateColumns: updateColumns?.call(StoryMedia.t),
      updateWhere: updateWhere?.call(StoryMedia.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StoryMedia] and returns the resulting row.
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
  /// The returned [StoryMedia] will have its `id` field set.
  Future<StoryMedia?> upsertRow(
    _is.DatabaseSession session,
    StoryMedia row, {
    required _is.ColumnSelections<StoryMediaTable> conflictColumns,
    _is.ColumnSelections<StoryMediaTable>? updateColumns,
    _is.WhereExpressionBuilder<StoryMediaTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StoryMedia>(
      row,
      conflictColumns: conflictColumns(StoryMedia.t),
      updateColumns: updateColumns?.call(StoryMedia.t),
      updateWhere: updateWhere?.call(StoryMedia.t),
      transaction: transaction,
    );
  }

  /// Updates all [StoryMedia]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StoryMedia>> update(
    _is.DatabaseSession session,
    List<StoryMedia> rows, {
    _is.ColumnSelections<StoryMediaTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StoryMedia>(
      rows,
      columns: columns?.call(StoryMedia.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StoryMedia]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StoryMedia> updateRow(
    _is.DatabaseSession session,
    StoryMedia row, {
    _is.ColumnSelections<StoryMediaTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StoryMedia>(
      row,
      columns: columns?.call(StoryMedia.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StoryMedia] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StoryMedia?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StoryMediaUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StoryMedia>(
      id,
      columnValues: columnValues(StoryMedia.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StoryMedia]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StoryMedia>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StoryMediaUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StoryMediaTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryMediaTable>? orderBy,
    _is.OrderByListBuilder<StoryMediaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StoryMedia>(
      columnValues: columnValues(StoryMedia.t.updateTable),
      where: where(StoryMedia.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StoryMedia.t),
      orderByList: orderByList?.call(StoryMedia.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StoryMedia]s in the list and returns the deleted rows.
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
  Future<List<StoryMedia>> delete(
    _is.DatabaseSession session,
    List<StoryMedia> rows, {
    _is.OrderByBuilder<StoryMediaTable>? orderBy,
    _is.OrderByListBuilder<StoryMediaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StoryMedia>(
      rows,
      orderBy: orderBy?.call(StoryMedia.t),
      orderByList: orderByList?.call(StoryMedia.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StoryMedia].
  Future<StoryMedia> deleteRow(
    _is.DatabaseSession session,
    StoryMedia row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StoryMedia>(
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
  Future<List<StoryMedia>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StoryMediaTable> where,
    _is.OrderByBuilder<StoryMediaTable>? orderBy,
    _is.OrderByListBuilder<StoryMediaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StoryMedia>(
      where: where(StoryMedia.t),
      orderBy: orderBy?.call(StoryMedia.t),
      orderByList: orderByList?.call(StoryMedia.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryMediaTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StoryMedia>(
      where: where?.call(StoryMedia.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StoryMedia] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StoryMediaTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StoryMedia>(
      where: where(StoryMedia.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
