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

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.authUserId,
    required this.displayName,
    _ikdggm58.LanguageCode? preferredLanguage,
    this.bio,
    bool? isModerator,
    DateTime? createdAt,
  }) : preferredLanguage = preferredLanguage ?? _ikdggm58.LanguageCode.en,
       isModerator = isModerator ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory UserProfile({
    int? id,
    required _isc.UuidValue authUserId,
    required String displayName,
    _ikdggm58.LanguageCode? preferredLanguage,
    String? bio,
    bool? isModerator,
    DateTime? createdAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      displayName: jsonSerialization['displayName'] as String,
      preferredLanguage: jsonSerialization['preferredLanguage'] == null
          ? null
          : _ikdggm58.LanguageCode.fromJson(
              (jsonSerialization['preferredLanguage'] as String),
            ),
      bio: jsonSerialization['bio'] as String?,
      isModerator: jsonSerialization['isModerator'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isModerator']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  String displayName;

  _ikdggm58.LanguageCode preferredLanguage;

  String? bio;

  bool isModerator;

  DateTime createdAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    String? displayName,
    _ikdggm58.LanguageCode? preferredLanguage,
    String? bio,
    bool? isModerator,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      'preferredLanguage': preferredLanguage.toJson(),
      if (bio != null) 'bio': bio,
      'isModerator': isModerator,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      'preferredLanguage': preferredLanguage.toJson(),
      if (bio != null) 'bio': bio,
      'isModerator': isModerator,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    required String displayName,
    _ikdggm58.LanguageCode? preferredLanguage,
    String? bio,
    bool? isModerator,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         displayName: displayName,
         preferredLanguage: preferredLanguage,
         bio: bio,
         isModerator: isModerator,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    String? displayName,
    _ikdggm58.LanguageCode? preferredLanguage,
    Object? bio = _Undefined,
    bool? isModerator,
    DateTime? createdAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      displayName: displayName ?? this.displayName,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      bio: bio is String? ? bio : this.bio,
      isModerator: isModerator ?? this.isModerator,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
