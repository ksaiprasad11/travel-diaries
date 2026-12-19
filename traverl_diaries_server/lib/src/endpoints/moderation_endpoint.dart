import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class ModerationEndpoint extends Endpoint {
  Future<UserProfile> _requireModerator(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required.');
    }
    final authUserId = UuidValue.fromString(authInfo.userIdentifier);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null || !profile.isModerator) {
      throw Exception('Moderator privileges required.');
    }
    return profile;
  }

  Future<ModerationStats> getStats(Session session) async {
    await _requireModerator(session);
    final all = await Story.db.find(session);
    var pending = 0;
    var sourceVerified = 0;
    var communityMemory = 0;
    var rejected = 0;

    for (final s in all) {
      switch (s.status) {
        case StoryStatus.pendingReview:
          pending++;
        case StoryStatus.sourceVerified:
          sourceVerified++;
        case StoryStatus.communityMemory:
          communityMemory++;
        case StoryStatus.rejected:
          rejected++;
      }
    }

    return ModerationStats(
      totalSubmissions: all.length,
      pendingCount: pending,
      approvedCount: sourceVerified + communityMemory,
      rejectedCount: rejected,
      sourceVerifiedCount: sourceVerified,
      communityMemoryCount: communityMemory,
    );
  }

  Future<List<ModerationQueueItem>> listQueue(
    Session session, {
    StoryStatus? status,
    String? search,
  }) async {
    await _requireModerator(session);
    final stories = await Story.db.find(
      session,
      where: status != null ? (t) => t.status.equals(status) : null,
      orderBy: (t) => t.createdAt,
    );

    final query = search?.trim().toLowerCase() ?? '';
    final items = <ModerationQueueItem>[];

    for (final story in stories) {
      final place = await Place.db.findById(session, story.placeId);
      final author = await UserProfile.db.findById(session, story.authorId);
      if (place == null || author == null) continue;

      if (query.isNotEmpty) {
        final matches = story.title.toLowerCase().contains(query) ||
            place.name.toLowerCase().contains(query) ||
            author.displayName.toLowerCase().contains(query);
        if (!matches) continue;
      }

      final media = await StoryMedia.db.find(
        session,
        where: (t) => t.storyId.equals(story.id!),
      );
      final sources = await StorySource.db.find(
        session,
        where: (t) => t.storyId.equals(story.id!),
      );

      items.add(
        ModerationQueueItem(
          story: story,
          place: place,
          author: author,
          imageCount:
              media.where((m) => m.mediaType == MediaType.image).length,
          audioCount:
              media.where((m) => m.mediaType == MediaType.audio).length,
          sourceCount: sources.length,
        ),
      );
    }

    return items;
  }

  Future<ModerationReviewDetails?> getReviewDetails(
    Session session,
    int storyId,
  ) async {
    await _requireModerator(session);
    final story = await Story.db.findById(session, storyId);
    if (story == null) return null;

    final place = await Place.db.findById(session, story.placeId);
    final author = await UserProfile.db.findById(session, story.authorId);
    if (place == null || author == null) return null;

    final media = await StoryMedia.db.find(
      session,
      where: (t) => t.storyId.equals(storyId),
      orderBy: (t) => t.createdAt,
    );
    final sources = await StorySource.db.find(
      session,
      where: (t) => t.storyId.equals(storyId),
      orderBy: (t) => t.createdAt,
    );
    final history = await ModerationLog.db.find(
      session,
      where: (t) => t.storyId.equals(storyId),
      orderBy: (t) => t.createdAt,
    );

    return ModerationReviewDetails(
      details: StoryDetails(
        story: story,
        place: place,
        author: author,
        media: media,
        sources: sources,
        isBookmarked: false,
      ),
      history: history,
    );
  }

  Future<Story> reviewStory(
    Session session, {
    required int storyId,
    required StoryStatus newStatus,
    String? notes,
  }) async {
    final admin = await _requireModerator(session);
    final story = await Story.db.findById(session, storyId);
    if (story == null) {
      throw Exception('Story not found.');
    }

    if (newStatus == StoryStatus.rejected &&
        (notes == null || notes.trim().isEmpty)) {
      throw Exception('A rejection reason is required.');
    }

    if (newStatus == StoryStatus.sourceVerified) {
      final sources = await StorySource.db.find(
        session,
        where: (t) => t.storyId.equals(storyId),
      );
      if (sources.isEmpty) {
        throw Exception(
          'At least one supporting source is required for SOURCE_VERIFIED.',
        );
      }
      for (final src in sources) {
        src.verifiedById = admin.id;
        await StorySource.db.updateRow(session, src);
      }
    }

    final previousStatus = story.status;
    story.status = newStatus;
    story.updatedAt = DateTime.now();
    final updated = await Story.db.updateRow(session, story);

    await ModerationLog.db.insertRow(
      session,
      ModerationLog(
        storyId: storyId,
        adminUserId: admin.id!,
        previousStatus: previousStatus,
        newStatus: newStatus,
        notes: notes?.trim(),
      ),
    );

    return updated;
  }

  /// Idempotent demo data seeder for Hyderabad landmarks (moderator-only).
  Future<int> seedDemoData(Session session) async {
    final admin = await _requireModerator(session);
    final existing = await Place.db.findFirstRow(
      session,
      where: (t) => t.name.equals('Charminar'),
    );
    if (existing != null) return 0;

    final charminar = await Place.db.insertRow(
      session,
      Place(
        name: 'Charminar',
        description:
            'Iconic 1591 monument and mosque at the heart of Hyderabad.',
        category: 'Heritage',
        latitude: 17.3616,
        longitude: 78.4747,
        city: 'Hyderabad',
        state: 'Telangana',
      ),
    );
    final charminarStory = await Story.db.insertRow(
      session,
      Story(
        placeId: charminar.id!,
        authorId: admin.id!,
        title: 'The Four Minarets of 1591',
        content:
            'Constructed in 1591 by Muhammad Quli Qutb Shah, Charminar marks the founding of Hyderabad and blends Indo-Islamic architecture.',
        originalLanguage: LanguageCode.en,
        status: StoryStatus.sourceVerified,
      ),
    );
    await StorySource.db.insertRow(
      session,
      StorySource(
        storyId: charminarStory.id!,
        title: 'Archaeological Survey of India — Charminar',
        url: 'https://asi.nic.in/',
        citation: 'ASI Monument Record, Hyderabad Circle',
        verifiedById: admin.id,
      ),
    );

    final golconda = await Place.db.insertRow(
      session,
      Place(
        name: 'Golconda Fort',
        description: 'Historic citadel and acoustic marvel of the Qutb Shahi dynasty.',
        category: 'Heritage',
        latitude: 17.3833,
        longitude: 78.4011,
        city: 'Hyderabad',
        state: 'Telangana',
      ),
    );
    final golcondaStory = await Story.db.insertRow(
      session,
      Story(
        placeId: golconda.id!,
        authorId: admin.id!,
        title: 'Echoes of Fateh Darwaza',
        content:
            'A hand clap at the Balahisar portico can be heard clearly at the hilltop pavilion nearly a kilometre away, designed as an early warning system.',
        originalLanguage: LanguageCode.en,
        status: StoryStatus.sourceVerified,
      ),
    );
    await StorySource.db.insertRow(
      session,
      StorySource(
        storyId: golcondaStory.id!,
        title: 'Telangana Tourism — Golconda Fort',
        url: 'https://tourism.telangana.gov.in/',
        citation: 'State Heritage Archive',
        verifiedById: admin.id,
      ),
    );

    final hussainSagar = await Place.db.insertRow(
      session,
      Place(
        name: 'Hussain Sagar',
        description: 'Heart-shaped lake built in 1563 connecting Hyderabad and Secunderabad.',
        category: 'Culture',
        latitude: 17.4239,
        longitude: 78.4738,
        city: 'Hyderabad',
        state: 'Telangana',
      ),
    );
    await Story.db.insertRow(
      session,
      Story(
        placeId: hussainSagar.id!,
        authorId: admin.id!,
        title: 'Evening Breeze by Tank Bund',
        content:
            'Families gather along Tank Bund every evening to watch the sunset reflect off the water and the monolithic Buddha statue.',
        originalLanguage: LanguageCode.en,
        status: StoryStatus.communityMemory,
      ),
    );

    return 3;
  }
}
