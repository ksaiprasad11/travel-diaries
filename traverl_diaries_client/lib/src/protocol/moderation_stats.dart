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

abstract class ModerationStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationStats._({
    required this.totalSubmissions,
    required this.pendingCount,
    required this.approvedCount,
    required this.rejectedCount,
    required this.sourceVerifiedCount,
    required this.communityMemoryCount,
  });

  factory ModerationStats({
    required int totalSubmissions,
    required int pendingCount,
    required int approvedCount,
    required int rejectedCount,
    required int sourceVerifiedCount,
    required int communityMemoryCount,
  }) = _ModerationStatsImpl;

  factory ModerationStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationStats(
      totalSubmissions: jsonSerialization['totalSubmissions'] as int,
      pendingCount: jsonSerialization['pendingCount'] as int,
      approvedCount: jsonSerialization['approvedCount'] as int,
      rejectedCount: jsonSerialization['rejectedCount'] as int,
      sourceVerifiedCount: jsonSerialization['sourceVerifiedCount'] as int,
      communityMemoryCount: jsonSerialization['communityMemoryCount'] as int,
    );
  }

  int totalSubmissions;

  int pendingCount;

  int approvedCount;

  int rejectedCount;

  int sourceVerifiedCount;

  int communityMemoryCount;

  /// Returns a shallow copy of this [ModerationStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationStats copyWith({
    int? totalSubmissions,
    int? pendingCount,
    int? approvedCount,
    int? rejectedCount,
    int? sourceVerifiedCount,
    int? communityMemoryCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationStats',
      'totalSubmissions': totalSubmissions,
      'pendingCount': pendingCount,
      'approvedCount': approvedCount,
      'rejectedCount': rejectedCount,
      'sourceVerifiedCount': sourceVerifiedCount,
      'communityMemoryCount': communityMemoryCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationStats',
      'totalSubmissions': totalSubmissions,
      'pendingCount': pendingCount,
      'approvedCount': approvedCount,
      'rejectedCount': rejectedCount,
      'sourceVerifiedCount': sourceVerifiedCount,
      'communityMemoryCount': communityMemoryCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ModerationStatsImpl extends ModerationStats {
  _ModerationStatsImpl({
    required int totalSubmissions,
    required int pendingCount,
    required int approvedCount,
    required int rejectedCount,
    required int sourceVerifiedCount,
    required int communityMemoryCount,
  }) : super._(
         totalSubmissions: totalSubmissions,
         pendingCount: pendingCount,
         approvedCount: approvedCount,
         rejectedCount: rejectedCount,
         sourceVerifiedCount: sourceVerifiedCount,
         communityMemoryCount: communityMemoryCount,
       );

  /// Returns a shallow copy of this [ModerationStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationStats copyWith({
    int? totalSubmissions,
    int? pendingCount,
    int? approvedCount,
    int? rejectedCount,
    int? sourceVerifiedCount,
    int? communityMemoryCount,
  }) {
    return ModerationStats(
      totalSubmissions: totalSubmissions ?? this.totalSubmissions,
      pendingCount: pendingCount ?? this.pendingCount,
      approvedCount: approvedCount ?? this.approvedCount,
      rejectedCount: rejectedCount ?? this.rejectedCount,
      sourceVerifiedCount: sourceVerifiedCount ?? this.sourceVerifiedCount,
      communityMemoryCount: communityMemoryCount ?? this.communityMemoryCount,
    );
  }
}
