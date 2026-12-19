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

abstract class StoryTranslation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int storyId;

  _ikdggm58.LanguageCode language;

  String translatedTitle;

  String translatedContent;

  DateTime createdAt;

  /// Returns a shallow copy of this [StoryTranslation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
