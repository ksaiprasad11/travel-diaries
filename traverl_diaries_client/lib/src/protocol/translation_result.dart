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

abstract class TranslationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TranslationResult._({
    required this.title,
    required this.content,
    required this.language,
    required this.isTranslated,
    this.statusMessage,
  });

  factory TranslationResult({
    required String title,
    required String content,
    required _ikdggm58.LanguageCode language,
    required bool isTranslated,
    String? statusMessage,
  }) = _TranslationResultImpl;

  factory TranslationResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return TranslationResult(
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String,
      language: _ikdggm58.LanguageCode.fromJson(
        (jsonSerialization['language'] as String),
      ),
      isTranslated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isTranslated'],
      ),
      statusMessage: jsonSerialization['statusMessage'] as String?,
    );
  }

  String title;

  String content;

  _ikdggm58.LanguageCode language;

  bool isTranslated;

  String? statusMessage;

  /// Returns a shallow copy of this [TranslationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TranslationResult copyWith({
    String? title,
    String? content,
    _ikdggm58.LanguageCode? language,
    bool? isTranslated,
    String? statusMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TranslationResult',
      'title': title,
      'content': content,
      'language': language.toJson(),
      'isTranslated': isTranslated,
      if (statusMessage != null) 'statusMessage': statusMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TranslationResult',
      'title': title,
      'content': content,
      'language': language.toJson(),
      'isTranslated': isTranslated,
      if (statusMessage != null) 'statusMessage': statusMessage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TranslationResultImpl extends TranslationResult {
  _TranslationResultImpl({
    required String title,
    required String content,
    required _ikdggm58.LanguageCode language,
    required bool isTranslated,
    String? statusMessage,
  }) : super._(
         title: title,
         content: content,
         language: language,
         isTranslated: isTranslated,
         statusMessage: statusMessage,
       );

  /// Returns a shallow copy of this [TranslationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TranslationResult copyWith({
    String? title,
    String? content,
    _ikdggm58.LanguageCode? language,
    bool? isTranslated,
    Object? statusMessage = _Undefined,
  }) {
    return TranslationResult(
      title: title ?? this.title,
      content: content ?? this.content,
      language: language ?? this.language,
      isTranslated: isTranslated ?? this.isTranslated,
      statusMessage: statusMessage is String?
          ? statusMessage
          : this.statusMessage,
    );
  }
}
