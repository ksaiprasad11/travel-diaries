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
import 'language_code.dart' as _ikdggm58;

abstract class StoryTranslation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StoryTranslation._({
    this.id,
    required this.storyId,
    required this.language,
    required this.translatedTitle,
    required this.translatedContent,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StoryTranslation({
    int? id,
    required int storyId,
    required _ikdggm58.LanguageCode language,
    required String translatedTitle,
    required String translatedContent,
    DateTime? createdAt,
  }) = _StoryTranslationImpl;

  factory StoryTranslation.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoryTranslation(
      id: jsonSerialization['id'] as int?,
      storyId: jsonSerialization['storyId'] as int,
      language: _ikdggm58.LanguageCode.fromJson(
        (jsonSerialization['language'] as String),
      ),
      translatedTitle: jsonSerialization['translatedTitle'] as String,
      translatedContent: jsonSerialization['translatedContent'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StoryTranslationTable();

  static const db = StoryTranslationRepository._();

  @override
  int? id;

  int storyId;

  _ikdggm58.LanguageCode language;

  String translatedTitle;

  String translatedContent;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StoryTranslation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StoryTranslation copyWith({
    int? id,
    int? storyId,
    _ikdggm58.LanguageCode? language,
    String? translatedTitle,
    String? translatedContent,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryTranslation',
      if (id != null) 'id': id,
      'storyId': storyId,
      'language': language.toJson(),
      'translatedTitle': translatedTitle,
      'translatedContent': translatedContent,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryTranslation',
      if (id != null) 'id': id,
      'storyId': storyId,
      'language': language.toJson(),
      'translatedTitle': translatedTitle,
      'translatedContent': translatedContent,
      'createdAt': createdAt.toJson(),
    };
  }

  static StoryTranslationInclude include() {
    return StoryTranslationInclude._();
  }

  static StoryTranslationIncludeList includeList({
    _is.WhereExpressionBuilder<StoryTranslationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<StoryTranslationTable>? orderByList,
    StoryTranslationInclude? include,
  }) {
    return StoryTranslationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StoryTranslation.t),
      orderByList: orderByList?.call(StoryTranslation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoryTranslationImpl extends StoryTranslation {
  _StoryTranslationImpl({
    int? id,
    required int storyId,
    required _ikdggm58.LanguageCode language,
    required String translatedTitle,
    required String translatedContent,
    DateTime? createdAt,
  }) : super._(
         id: id,
         storyId: storyId,
         language: language,
         translatedTitle: translatedTitle,
         translatedContent: translatedContent,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StoryTranslation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StoryTranslation copyWith({
    Object? id = _Undefined,
    int? storyId,
    _ikdggm58.LanguageCode? language,
    String? translatedTitle,
    String? translatedContent,
    DateTime? createdAt,
  }) {
    return StoryTranslation(
      id: id is int? ? id : this.id,
      storyId: storyId ?? this.storyId,
      language: language ?? this.language,
      translatedTitle: translatedTitle ?? this.translatedTitle,
      translatedContent: translatedContent ?? this.translatedContent,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StoryTranslationUpdateTable
    extends _is.UpdateTable<StoryTranslationTable> {
  StoryTranslationUpdateTable(super.table);

  _is.ColumnValue<int, int> storyId(int value) => _is.ColumnValue(
    table.storyId,
    value,
  );

  _is.ColumnValue<_ikdggm58.LanguageCode, _ikdggm58.LanguageCode> language(
    _ikdggm58.LanguageCode value,
  ) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> translatedTitle(String value) =>
      _is.ColumnValue(
        table.translatedTitle,
        value,
      );

  _is.ColumnValue<String, String> translatedContent(String value) =>
      _is.ColumnValue(
        table.translatedContent,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StoryTranslationTable extends _is.Table<int?> {
  StoryTranslationTable({super.tableRelation})
    : super(tableName: 'story_translations') {
    updateTable = StoryTranslationUpdateTable(this);
    storyId = _is.ColumnInt(
      'storyId',
      this,
    );
    language = _is.ColumnEnum(
      'language',
      this,
      _is.EnumSerialization.byName,
    );
    translatedTitle = _is.ColumnString(
      'translatedTitle',
      this,
    );
    translatedContent = _is.ColumnString(
      'translatedContent',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final StoryTranslationUpdateTable updateTable;

  late final _is.ColumnInt storyId;

  late final _is.ColumnEnum<_ikdggm58.LanguageCode> language;

  late final _is.ColumnString translatedTitle;

  late final _is.ColumnString translatedContent;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    storyId,
    language,
    translatedTitle,
    translatedContent,
    createdAt,
  ];
}

class StoryTranslationInclude extends _is.IncludeObject {
  StoryTranslationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StoryTranslation.t;
}

class StoryTranslationIncludeList extends _is.IncludeList {
  StoryTranslationIncludeList._({
    _is.WhereExpressionBuilder<StoryTranslationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StoryTranslation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StoryTranslation.t;
}

class StoryTranslationRepository {
  const StoryTranslationRepository._();

  /// Returns a list of [StoryTranslation]s matching the given query parameters.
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
  Future<List<StoryTranslation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTranslationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<StoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StoryTranslation>(
      where: where?.call(StoryTranslation.t),
      orderBy: orderBy?.call(StoryTranslation.t),
      orderByList: orderByList?.call(StoryTranslation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StoryTranslation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StoryTranslation.t`.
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
  _ida.Stream<List<StoryTranslation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTranslationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<StoryTranslationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StoryTranslation>(
      where: where?.call(StoryTranslation.t),
      orderBy: orderBy?.call(StoryTranslation.t),
      orderByList: orderByList?.call(StoryTranslation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StoryTranslation] matching the given query parameters.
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
  Future<StoryTranslation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTranslationTable>? where,
    int? offset,
    _is.OrderByBuilder<StoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<StoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StoryTranslation>(
      where: where?.call(StoryTranslation.t),
      orderBy: orderBy?.call(StoryTranslation.t),
      orderByList: orderByList?.call(StoryTranslation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StoryTranslation] by its [id] or null if no such row exists.
  Future<StoryTranslation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StoryTranslation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StoryTranslation]s in the list and returns the inserted rows.
  ///
  /// The returned [StoryTranslation]s will have their `id` fields set.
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
  Future<List<StoryTranslation>> insert(
    _is.DatabaseSession session,
    List<StoryTranslation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StoryTranslation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StoryTranslation] and returns the inserted row.
  ///
  /// The returned [StoryTranslation] will have its `id` field set.
  Future<StoryTranslation> insertRow(
    _is.DatabaseSession session,
    StoryTranslation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StoryTranslation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StoryTranslation]s in the list and returns the resulting rows.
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
  /// The returned [StoryTranslation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StoryTranslation>> upsert(
    _is.DatabaseSession session,
    List<StoryTranslation> rows, {
    required _is.ColumnSelections<StoryTranslationTable> conflictColumns,
    _is.ColumnSelections<StoryTranslationTable>? updateColumns,
    _is.WhereExpressionBuilder<StoryTranslationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StoryTranslation>(
      rows,
      conflictColumns: conflictColumns(StoryTranslation.t),
      updateColumns: updateColumns?.call(StoryTranslation.t),
      updateWhere: updateWhere?.call(StoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StoryTranslation] and returns the resulting row.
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
  /// The returned [StoryTranslation] will have its `id` field set.
  Future<StoryTranslation?> upsertRow(
    _is.DatabaseSession session,
    StoryTranslation row, {
    required _is.ColumnSelections<StoryTranslationTable> conflictColumns,
    _is.ColumnSelections<StoryTranslationTable>? updateColumns,
    _is.WhereExpressionBuilder<StoryTranslationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StoryTranslation>(
      row,
      conflictColumns: conflictColumns(StoryTranslation.t),
      updateColumns: updateColumns?.call(StoryTranslation.t),
      updateWhere: updateWhere?.call(StoryTranslation.t),
      transaction: transaction,
    );
  }

  /// Updates all [StoryTranslation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StoryTranslation>> update(
    _is.DatabaseSession session,
    List<StoryTranslation> rows, {
    _is.ColumnSelections<StoryTranslationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StoryTranslation>(
      rows,
      columns: columns?.call(StoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StoryTranslation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StoryTranslation> updateRow(
    _is.DatabaseSession session,
    StoryTranslation row, {
    _is.ColumnSelections<StoryTranslationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StoryTranslation>(
      row,
      columns: columns?.call(StoryTranslation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StoryTranslation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StoryTranslation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StoryTranslationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StoryTranslation>(
      id,
      columnValues: columnValues(StoryTranslation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StoryTranslation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StoryTranslation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StoryTranslationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<StoryTranslationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<StoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StoryTranslation>(
      columnValues: columnValues(StoryTranslation.t.updateTable),
      where: where(StoryTranslation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StoryTranslation.t),
      orderByList: orderByList?.call(StoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StoryTranslation]s in the list and returns the deleted rows.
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
  Future<List<StoryTranslation>> delete(
    _is.DatabaseSession session,
    List<StoryTranslation> rows, {
    _is.OrderByBuilder<StoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<StoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StoryTranslation>(
      rows,
      orderBy: orderBy?.call(StoryTranslation.t),
      orderByList: orderByList?.call(StoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StoryTranslation].
  Future<StoryTranslation> deleteRow(
    _is.DatabaseSession session,
    StoryTranslation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StoryTranslation>(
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
  Future<List<StoryTranslation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StoryTranslationTable> where,
    _is.OrderByBuilder<StoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<StoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StoryTranslation>(
      where: where(StoryTranslation.t),
      orderBy: orderBy?.call(StoryTranslation.t),
      orderByList: orderByList?.call(StoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTranslationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StoryTranslation>(
      where: where?.call(StoryTranslation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StoryTranslation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StoryTranslationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StoryTranslation>(
      where: where(StoryTranslation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
