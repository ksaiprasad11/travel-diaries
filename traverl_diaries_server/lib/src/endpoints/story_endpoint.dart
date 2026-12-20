import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class StoryEndpoint extends Endpoint {
  Future<List<Story>> listApprovedStories(
    Session session, {
    int limit = 50,
  }) async {
    return Story.db.find(
      session,
      where: (t) =>
          t.status.equals(StoryStatus.sourceVerified) |
          t.status.equals(StoryStatus.communityMemory),
      orderBy: (t) => t.createdAt,
      limit: limit,
    );
  }

  Future<List<Story>> listStoriesByPlace(
    Session session,
    int placeId,
  ) async {
    return Story.db.find(
      session,
      where: (t) =>
          t.placeId.equals(placeId) &
          (t.status.equals(StoryStatus.sourceVerified) |
              t.status.equals(StoryStatus.communityMemory)),
      orderBy: (t) => t.createdAt,
    );
  }

  Future<Story?> getStoryById(Session session, int id) async {
    return Story.db.findById(session, id);
  }

  Future<StoryDetails?> getStoryDetails(Session session, int storyId) async {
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

    var isBookmarked = false;
    final authInfo = session.authenticated;
    if (authInfo != null) {
      final authUserId = UuidValue.fromString(authInfo.userIdentifier);
      final profile = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      if (profile?.id != null) {
        final bookmark = await Bookmark.db.findFirstRow(
          session,
          where: (t) =>
              t.userId.equals(profile!.id!) & t.storyId.equals(storyId),
        );
        isBookmarked = bookmark != null;
      }
    }

    return StoryDetails(
      story: story,
      place: place,
      author: author,
      media: media,
      sources: sources,
      isBookmarked: isBookmarked,
    );
  }

  Future<String> uploadMedia(
    Session session,
    String path,
    ByteData data,
  ) async {
    if (session.authenticated == null) {
      throw Exception('Authentication required to upload media.');
    }
    await session.storage.storeFile(
      storageId: 'private',
      path: path,
      byteData: data,
    );
    return path;
  }

  Future<ByteData?> getMediaBytes(
    Session session, {
    required int storyId,
    required String storagePath,
  }) async {
    final media = await StoryMedia.db.findFirstRow(
      session,
      where: (t) =>
          t.storyId.equals(storyId) & t.storagePath.equals(storagePath),
    );
    if (media == null) {
      throw Exception('Media not found for this story.');
    }

    final story = await Story.db.findById(session, media.storyId);
    if (story == null) return null;

    final isApproved = story.status == StoryStatus.sourceVerified ||
        story.status == StoryStatus.communityMemory;
    if (!isApproved) {
      final authInfo = session.authenticated;
      if (authInfo == null) {
        throw Exception('Authentication required to view pending media.');
      }
      final authUserId = UuidValue.fromString(authInfo.userIdentifier);
      final profile = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      final isOwner = profile?.id == story.authorId;
      final isMod = profile?.isModerator == true;
      if (!isOwner && !isMod) {
        throw Exception('Not authorized to view this media.');
      }
    }

    try {
      return await session.storage.retrieveFile(
        storageId: 'private',
        path: storagePath,
      );
    } catch (_) {
      return session.storage.retrieveFile(
        storageId: 'public',
        path: storagePath,
      );
    }
  }

  Future<Story> createStorySubmission(
    Session session, {
    required String title,
    required String content,
    required String category,
    required LanguageCode originalLanguage,
    int? placeId,
    String? placeName,
    String? placeCity,
    String? placeState,
    double? latitude,
    double? longitude,
    List<String> imagePaths = const [],
    String? audioPath,
    int? audioDurationSeconds,
    String? sourceTitle,
    String? sourceUrl,
    String? sourceCitation,
  }) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required to submit a story.');
    }
    if (title.trim().isEmpty || content.trim().isEmpty) {
      throw Exception('Title and story content are required.');
    }

    final authUserId = UuidValue.fromString(authInfo.userIdentifier);
    var profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    profile ??= await UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        displayName: 'Traveler',
        preferredLanguage: originalLanguage,
        isModerator: false,
      ),
    );

    int resolvedPlaceId;
    if (placeId != null) {
      resolvedPlaceId = placeId;
    } else {
      if (placeName == null ||
          placeName.trim().isEmpty ||
          latitude == null ||
          longitude == null) {
        throw Exception('Place name and coordinates are required.');
      }
      final newPlace = await Place.db.insertRow(
        session,
        Place(
          name: placeName.trim(),
          description: 'Community-contributed location',
          category: category,
          latitude: latitude,
          longitude: longitude,
          city: (placeCity ?? 'Unknown').trim(),
          state: (placeState ?? 'India').trim(),
        ),
      );
      resolvedPlaceId = newPlace.id!;
    }

    final story = await Story.db.insertRow(
      session,
      Story(
        placeId: resolvedPlaceId,
        authorId: profile.id!,
        title: title.trim(),
        content: content.trim(),
        originalLanguage: originalLanguage,
        status: StoryStatus.pendingReview,
      ),
    );

    for (final path in imagePaths) {
      await StoryMedia.db.insertRow(
        session,
        StoryMedia(
          storyId: story.id!,
          mediaType: MediaType.image,
          storagePath: path,
        ),
      );
    }

    if (audioPath != null && audioPath.isNotEmpty) {
      await StoryMedia.db.insertRow(
        session,
        StoryMedia(
          storyId: story.id!,
          mediaType: MediaType.audio,
          storagePath: audioPath,
          durationSeconds: audioDurationSeconds,
        ),
      );
    }

    if (sourceTitle != null && sourceTitle.trim().isNotEmpty) {
      await StorySource.db.insertRow(
        session,
        StorySource(
          storyId: story.id!,
          title: sourceTitle.trim(),
          url: sourceUrl?.trim(),
          citation: sourceCitation?.trim(),
        ),
      );
    }

    await Contribution.db.insertRow(
      session,
      Contribution(
        storyId: story.id!,
        contributorId: profile.id!,
        note: 'Initial submission',
      ),
    );

    return story;
  }

  Future<List<Story>> listMySubmissions(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) return [];

    final authUserId = UuidValue.fromString(authInfo.userIdentifier);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile?.id == null) return [];

    return Story.db.find(
      session,
      where: (t) => t.authorId.equals(profile!.id!),
      orderBy: (t) => t.createdAt,
    );
  }

  Future<bool> toggleBookmark(Session session, int storyId) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required to bookmark stories.');
    }

    final authUserId = UuidValue.fromString(authInfo.userIdentifier);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile?.id == null) return false;

    final existing = await Bookmark.db.findFirstRow(
      session,
      where: (t) =>
          t.userId.equals(profile!.id!) & t.storyId.equals(storyId),
    );

    if (existing != null) {
      await Bookmark.db.deleteRow(session, existing);
      return false;
    }

    await Bookmark.db.insertRow(
      session,
      Bookmark(userId: profile!.id!, storyId: storyId),
    );
    return true;
  }

  Future<List<StoryDetails>> listBookmarkedStories(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) return [];

    final authUserId = UuidValue.fromString(authInfo.userIdentifier);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile?.id == null) return [];

    final bookmarks = await Bookmark.db.find(
      session,
      where: (t) => t.userId.equals(profile!.id!),
      orderBy: (t) => t.createdAt,
    );

    final results = <StoryDetails>[];
    for (final b in bookmarks) {
      final details = await getStoryDetails(session, b.storyId);
      if (details != null) {
        results.add(details);
      }
    }
    return results;
  }

  Future<TranslationResult> getStoryTranslation(
    Session session, {
    required int storyId,
    required LanguageCode targetLanguage,
  }) async {
    if (storyId <= 0) {
      throw Exception('Invalid story ID.');
    }

    final story = await Story.db.findById(session, storyId);
    if (story == null) {
      throw Exception('Story not found.');
    }

    if (story.status != StoryStatus.sourceVerified &&
        story.status != StoryStatus.communityMemory) {
      throw Exception('Only approved stories can be translated.');
    }

    if (targetLanguage == story.originalLanguage) {
      return TranslationResult(
        title: story.title,
        content: story.content,
        language: story.originalLanguage,
        isTranslated: true,
        statusMessage: 'Original language',
      );
    }

    final cached = await StoryTranslation.db.findFirstRow(
      session,
      where: (t) =>
          t.storyId.equals(storyId) & t.language.equals(targetLanguage),
    );
    if (cached != null) {
      return TranslationResult(
        title: cached.translatedTitle,
        content: cached.translatedContent,
        language: cached.language,
        isTranslated: true,
        statusMessage: 'Cached translation',
      );
    }

    final apiKey = session.passwords['openRouterApiKey'] ??
        session.passwords['geminiApiKey'] ??
        Platform.environment['camerakey'] ??
        Platform.environment['openRouterApiKey'];
    if (apiKey == null || apiKey.trim().isEmpty) {
      return TranslationResult(
        title: story.title,
        content: story.content,
        language: story.originalLanguage,
        isTranslated: false,
        statusMessage:
            'Translation service is not configured. Showing original language.',
      );
    }

    try {
      final translated = await _translateWithGemini(
        apiKey: apiKey.trim(),
        title: story.title,
        content: story.content,
        targetLanguage: targetLanguage,
      );

      try {
        await StoryTranslation.db.insertRow(
          session,
          StoryTranslation(
            storyId: storyId,
            language: targetLanguage,
            translatedTitle: translated.$1,
            translatedContent: translated.$2,
          ),
        );
      } catch (_) {
        // Concurrent request may have inserted the same (storyId, language) row.
        final existing = await StoryTranslation.db.findFirstRow(
          session,
          where: (t) =>
              t.storyId.equals(storyId) & t.language.equals(targetLanguage),
        );
        if (existing != null) {
          return TranslationResult(
            title: existing.translatedTitle,
            content: existing.translatedContent,
            language: existing.language,
            isTranslated: true,
            statusMessage: 'Cached translation',
          );
        }
      }

      return TranslationResult(
        title: translated.$1,
        content: translated.$2,
        language: targetLanguage,
        isTranslated: true,
        statusMessage: 'Translated to ${targetLanguage.name.toUpperCase()}',
      );
    } catch (_) {
      return TranslationResult(
        title: story.title,
        content: story.content,
        language: story.originalLanguage,
        isTranslated: false,
        statusMessage:
            'Translation temporarily unavailable. Showing original language.',
      );
    }
  }

  Future<(String, String)> _translateWithGemini({
    required String apiKey,
    required String title,
    required String content,
    required LanguageCode targetLanguage,
  }) async {
    final langName = switch (targetLanguage) {
      LanguageCode.en => 'English',
      LanguageCode.te => 'Telugu',
      LanguageCode.hi => 'Hindi',
    };

    final uri = Uri.parse('https://openrouter.ai/api/v1/chat/completions');
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
    try {
      final request = await client.postUrl(uri).timeout(
            const Duration(seconds: 15),
          );
      request.headers.contentType = ContentType.json;
      request.headers.set('Authorization', 'Bearer $apiKey');
      request.write(
        jsonEncode({
          'model': 'google/gemini-2.0-flash-001',
          'messages': [
            {
              'role': 'user',
              'content':
                  'Translate the following story title and content into $langName. '
                  'Return ONLY valid JSON with keys "title" and "content".\n\n'
                  'Title: $title\nContent: $content',
            },
          ],
        }),
      );
      final response = await request.close().timeout(
            const Duration(seconds: 15),
          );
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode != 200) {
        throw Exception('Translation API error ${response.statusCode}');
      }
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final text = (decoded['choices'] as List).first['message']['content']
          as String;
      final cleaned = text
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();
      final parsed = jsonDecode(cleaned) as Map<String, dynamic>;
      return (
        (parsed['title'] as String).trim(),
        (parsed['content'] as String).trim(),
      );
    } finally {
      client.close();
    }
  }
}
