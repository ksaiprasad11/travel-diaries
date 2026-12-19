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
import 'media_type.dart' as _irb89da8;

abstract class StoryMedia
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int storyId;

  _irb89da8.MediaType mediaType;

  String storagePath;

  String? caption;

  int? durationSeconds;

  DateTime createdAt;

  /// Returns a shallow copy of this [StoryMedia]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
