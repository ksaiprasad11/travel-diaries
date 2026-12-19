import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class UserProfileEndpoint extends Endpoint {
  Future<UserProfile?> getCurrentProfile(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) return null;

    final authUserId = UuidValue.fromString(authInfo.userIdentifier);
    return UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  Future<UserProfile> upsertProfile(
    Session session, {
    required String displayName,
    LanguageCode preferredLanguage = LanguageCode.en,
    String? bio,
  }) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required to update profile.');
    }

    final authUserId = UuidValue.fromString(authInfo.userIdentifier);
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (existing != null) {
      existing.displayName = displayName.trim();
      existing.preferredLanguage = preferredLanguage;
      existing.bio = bio?.trim();
      return UserProfile.db.updateRow(session, existing);
    }

    final created = UserProfile(
      authUserId: authUserId,
      displayName: displayName.trim(),
      preferredLanguage: preferredLanguage,
      bio: bio?.trim(),
      isModerator: false,
    );
    return UserProfile.db.insertRow(session, created);
  }
}
