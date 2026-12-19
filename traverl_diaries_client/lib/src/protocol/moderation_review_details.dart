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
import 'moderation_log.dart' as _i0j16iwz;
import 'story_details.dart' as _iq4qh1pu;

abstract class ModerationReviewDetails
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationReviewDetails._({
    required this.details,
    required this.history,
  });

  factory ModerationReviewDetails({
    required _iq4qh1pu.StoryDetails details,
    required List<_i0j16iwz.ModerationLog> history,
  }) = _ModerationReviewDetailsImpl;

  factory ModerationReviewDetails.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ModerationReviewDetails(
      details: _iez78v81.Protocol().deserialize<_iq4qh1pu.StoryDetails>(
        jsonSerialization['details'],
      ),
      history: _iez78v81.Protocol().deserialize<List<_i0j16iwz.ModerationLog>>(
        jsonSerialization['history'],
      ),
    );
  }

  _iq4qh1pu.StoryDetails details;

  List<_i0j16iwz.ModerationLog> history;

  /// Returns a shallow copy of this [ModerationReviewDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationReviewDetails copyWith({
    _iq4qh1pu.StoryDetails? details,
    List<_i0j16iwz.ModerationLog>? history,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationReviewDetails',
      'details': details.toJson(),
      'history': history.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationReviewDetails',
      'details': details.toJsonForProtocol(),
      'history': history.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ModerationReviewDetailsImpl extends ModerationReviewDetails {
  _ModerationReviewDetailsImpl({
    required _iq4qh1pu.StoryDetails details,
    required List<_i0j16iwz.ModerationLog> history,
  }) : super._(
         details: details,
         history: history,
       );

  /// Returns a shallow copy of this [ModerationReviewDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationReviewDetails copyWith({
    _iq4qh1pu.StoryDetails? details,
    List<_i0j16iwz.ModerationLog>? history,
  }) {
    return ModerationReviewDetails(
      details: details ?? this.details.copyWith(),
      history: history ?? this.history.map((e0) => e0.copyWith()).toList(),
    );
  }
}
