import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'package:traverl_diaries_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Place and Story endpoints', (sessionBuilder, endpoints) {
    test(
      'inserting Place, UserProfile, and Story records works and nearby/place queries return expected results',
      () async {
        final session = sessionBuilder.build();

        final author = await UserProfile.db.insertRow(
          session,
          UserProfile(
            authUserId: UuidValue.fromString(const Uuid().v4()),
            displayName: 'Aarav',
            preferredLanguage: LanguageCode.en,
            isModerator: false,
          ),
        );

        final charminar = await Place.db.insertRow(
          session,
          Place(
            name: 'Charminar',
            description: 'Iconic 16th-century monument in Hyderabad.',
            category: 'Heritage',
            latitude: 17.3616,
            longitude: 78.4747,
            city: 'Hyderabad',
            state: 'Telangana',
          ),
        );

        await Story.db.insertRow(
          session,
          Story(
            placeId: charminar.id!,
            authorId: author.id!,
            title: 'The Four Minarets',
            content: 'Built in 1591 by Muhammad Quli Qutb Shah.',
            originalLanguage: LanguageCode.en,
            status: StoryStatus.sourceVerified,
          ),
        );

        final places = await endpoints.place.listPlaces(
          sessionBuilder,
          limit: 10,
        );
        expect(places.any((p) => p.name == 'Charminar'), isTrue);

        final nearby = await endpoints.place.getNearbyPlaces(
          sessionBuilder,
          latitude: 17.3617,
          longitude: 78.4748,
          radiusMeters: 100.0,
        );
        expect(nearby.length, 1);
        expect(nearby.first.name, 'Charminar');

        final stories = await endpoints.story.listStoriesByPlace(
          sessionBuilder,
          charminar.id!,
        );
        expect(stories.length, 1);
        expect(stories.first.title, 'The Four Minarets');
      },
    );
  });
}
