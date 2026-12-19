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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'story_status.dart' as _ixc1exsr;

abstract class ModerationLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationLog._({
    this.id,
    required this.storyId,
    required this.adminUserId,
    required this.previousStatus,
    required this.newStatus,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ModerationLog({
    int? id,
    required int storyId,
    required int adminUserId,
    required _ixc1exsr.StoryStatus previousStatus,
    required _ixc1exsr.StoryStatus newStatus,
    String? notes,
    DateTime? createdAt,
  }) = _ModerationLogImpl;

  factory ModerationLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationLog(
      id: jsonSerialization['id'] as int?,
      storyId: jsonSerialization['storyId'] as int,
      adminUserId: jsonSerialization['adminUserId'] as int,
      previousStatus: _ixc1exsr.StoryStatus.fromJson(
        (jsonSerialization['previousStatus'] as String),
      ),
      newStatus: _ixc1exsr.StoryStatus.fromJson(
        (jsonSerialization['newStatus'] as String),
      ),
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int storyId;

  int adminUserId;

  _ixc1exsr.StoryStatus previousStatus;

  _ixc1exsr.StoryStatus newStatus;

  String? notes;

  DateTime createdAt;

  /// Returns a shallow copy of this [ModerationLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationLog copyWith({
    int? id,
    int? storyId,
    int? adminUserId,
    _ixc1exsr.StoryStatus? previousStatus,
    _ixc1exsr.StoryStatus? newStatus,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationLog',
      if (id != null) 'id': id,
      'storyId': storyId,
      'adminUserId': adminUserId,
      'previousStatus': previousStatus.toJson(),
      'newStatus': newStatus.toJson(),
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationLog',
      if (id != null) 'id': id,
      'storyId': storyId,
      'adminUserId': adminUserId,
      'previousStatus': previousStatus.toJson(),
      'newStatus': newStatus.toJson(),
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModerationLogImpl extends ModerationLog {
  _ModerationLogImpl({
    int? id,
    required int storyId,
    required int adminUserId,
    required _ixc1exsr.StoryStatus previousStatus,
    required _ixc1exsr.StoryStatus newStatus,
    String? notes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         storyId: storyId,
         adminUserId: adminUserId,
         previousStatus: previousStatus,
         newStatus: newStatus,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ModerationLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationLog copyWith({
    Object? id = _Undefined,
    int? storyId,
    int? adminUserId,
    _ixc1exsr.StoryStatus? previousStatus,
    _ixc1exsr.StoryStatus? newStatus,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return ModerationLog(
      id: id is int? ? id : this.id,
      storyId: storyId ?? this.storyId,
      adminUserId: adminUserId ?? this.adminUserId,
      previousStatus: previousStatus ?? this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
