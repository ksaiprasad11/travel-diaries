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

abstract class Contribution
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Contribution._({
    this.id,
    required this.storyId,
    required this.contributorId,
    this.note,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Contribution({
    int? id,
    required int storyId,
    required int contributorId,
    String? note,
    DateTime? createdAt,
  }) = _ContributionImpl;

  factory Contribution.fromJson(Map<String, dynamic> jsonSerialization) {
    return Contribution(
      id: jsonSerialization['id'] as int?,
      storyId: jsonSerialization['storyId'] as int,
      contributorId: jsonSerialization['contributorId'] as int,
      note: jsonSerialization['note'] as String?,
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

  int contributorId;

  String? note;

  DateTime createdAt;

  /// Returns a shallow copy of this [Contribution]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Contribution copyWith({
    int? id,
    int? storyId,
    int? contributorId,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Contribution',
      if (id != null) 'id': id,
      'storyId': storyId,
      'contributorId': contributorId,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Contribution',
      if (id != null) 'id': id,
      'storyId': storyId,
      'contributorId': contributorId,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContributionImpl extends Contribution {
  _ContributionImpl({
    int? id,
    required int storyId,
    required int contributorId,
    String? note,
    DateTime? createdAt,
  }) : super._(
         id: id,
         storyId: storyId,
         contributorId: contributorId,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Contribution]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Contribution copyWith({
    Object? id = _Undefined,
    int? storyId,
    int? contributorId,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return Contribution(
      id: id is int? ? id : this.id,
      storyId: storyId ?? this.storyId,
      contributorId: contributorId ?? this.contributorId,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
