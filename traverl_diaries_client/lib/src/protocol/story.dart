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
import 'language_code.dart' as _ikdggm58;
import 'story_status.dart' as _ixc1exsr;

abstract class Story
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Story._({
    this.id,
    required this.placeId,
    required this.authorId,
    required this.title,
    required this.content,
    _ikdggm58.LanguageCode? originalLanguage,
    _ixc1exsr.StoryStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : originalLanguage = originalLanguage ?? _ikdggm58.LanguageCode.en,
       status = status ?? _ixc1exsr.StoryStatus.pendingReview,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Story({
    int? id,
    required int placeId,
    required int authorId,
    required String title,
    required String content,
    _ikdggm58.LanguageCode? originalLanguage,
    _ixc1exsr.StoryStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _StoryImpl;

  factory Story.fromJson(Map<String, dynamic> jsonSerialization) {
    return Story(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      authorId: jsonSerialization['authorId'] as int,
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String,
      originalLanguage: jsonSerialization['originalLanguage'] == null
          ? null
          : _ikdggm58.LanguageCode.fromJson(
              (jsonSerialization['originalLanguage'] as String),
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _ixc1exsr.StoryStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  int authorId;

  String title;

  String content;

  _ikdggm58.LanguageCode originalLanguage;

  _ixc1exsr.StoryStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Story copyWith({
    int? id,
    int? placeId,
    int? authorId,
    String? title,
    String? content,
    _ikdggm58.LanguageCode? originalLanguage,
    _ixc1exsr.StoryStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'authorId': authorId,
      'title': title,
      'content': content,
      'originalLanguage': originalLanguage.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'authorId': authorId,
      'title': title,
      'content': content,
      'originalLanguage': originalLanguage.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoryImpl extends Story {
  _StoryImpl({
    int? id,
    required int placeId,
    required int authorId,
    required String title,
    required String content,
    _ikdggm58.LanguageCode? originalLanguage,
    _ixc1exsr.StoryStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         placeId: placeId,
         authorId: authorId,
         title: title,
         content: content,
         originalLanguage: originalLanguage,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Story copyWith({
    Object? id = _Undefined,
    int? placeId,
    int? authorId,
    String? title,
    String? content,
    _ikdggm58.LanguageCode? originalLanguage,
    _ixc1exsr.StoryStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Story(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      authorId: authorId ?? this.authorId,
      title: title ?? this.title,
      content: content ?? this.content,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
