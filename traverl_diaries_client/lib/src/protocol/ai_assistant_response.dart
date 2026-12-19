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
import 'package:traverl_diaries_client/src/protocol/protocol.dart' as _iez78v81;
import 'story_source.dart' as _iicv6qf0;
import 'story_status.dart' as _ixc1exsr;

abstract class AiAssistantResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AiAssistantResponse._({
    required this.answerText,
    required this.verificationStatus,
    required this.evidenceReferences,
    required this.isFallback,
    required this.insufficientEvidence,
    this.notice,
  });

  factory AiAssistantResponse({
    required String answerText,
    required _ixc1exsr.StoryStatus verificationStatus,
    required List<_iicv6qf0.StorySource> evidenceReferences,
    required bool isFallback,
    required bool insufficientEvidence,
    String? notice,
  }) = _AiAssistantResponseImpl;

  factory AiAssistantResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiAssistantResponse(
      answerText: jsonSerialization['answerText'] as String,
      verificationStatus: _ixc1exsr.StoryStatus.fromJson(
        (jsonSerialization['verificationStatus'] as String),
      ),
      evidenceReferences: _iez78v81.Protocol()
          .deserialize<List<_iicv6qf0.StorySource>>(
            jsonSerialization['evidenceReferences'],
          ),
      isFallback: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isFallback'],
      ),
      insufficientEvidence: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['insufficientEvidence'],
      ),
      notice: jsonSerialization['notice'] as String?,
    );
  }

  String answerText;

  _ixc1exsr.StoryStatus verificationStatus;

  List<_iicv6qf0.StorySource> evidenceReferences;

  bool isFallback;

  bool insufficientEvidence;

  String? notice;

  /// Returns a shallow copy of this [AiAssistantResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AiAssistantResponse copyWith({
    String? answerText,
    _ixc1exsr.StoryStatus? verificationStatus,
    List<_iicv6qf0.StorySource>? evidenceReferences,
    bool? isFallback,
    bool? insufficientEvidence,
    String? notice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiAssistantResponse',
      'answerText': answerText,
      'verificationStatus': verificationStatus.toJson(),
      'evidenceReferences': evidenceReferences.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'isFallback': isFallback,
      'insufficientEvidence': insufficientEvidence,
      if (notice != null) 'notice': notice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiAssistantResponse',
      'answerText': answerText,
      'verificationStatus': verificationStatus.toJson(),
      'evidenceReferences': evidenceReferences.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'isFallback': isFallback,
      'insufficientEvidence': insufficientEvidence,
      if (notice != null) 'notice': notice,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AiAssistantResponseImpl extends AiAssistantResponse {
  _AiAssistantResponseImpl({
    required String answerText,
    required _ixc1exsr.StoryStatus verificationStatus,
    required List<_iicv6qf0.StorySource> evidenceReferences,
    required bool isFallback,
    required bool insufficientEvidence,
    String? notice,
  }) : super._(
         answerText: answerText,
         verificationStatus: verificationStatus,
         evidenceReferences: evidenceReferences,
         isFallback: isFallback,
         insufficientEvidence: insufficientEvidence,
         notice: notice,
       );

  /// Returns a shallow copy of this [AiAssistantResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AiAssistantResponse copyWith({
    String? answerText,
    _ixc1exsr.StoryStatus? verificationStatus,
    List<_iicv6qf0.StorySource>? evidenceReferences,
    bool? isFallback,
    bool? insufficientEvidence,
    Object? notice = _Undefined,
  }) {
    return AiAssistantResponse(
      answerText: answerText ?? this.answerText,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      evidenceReferences:
          evidenceReferences ??
          this.evidenceReferences.map((e0) => e0.copyWith()).toList(),
      isFallback: isFallback ?? this.isFallback,
      insufficientEvidence: insufficientEvidence ?? this.insufficientEvidence,
      notice: notice is String? ? notice : this.notice,
    );
  }
}
