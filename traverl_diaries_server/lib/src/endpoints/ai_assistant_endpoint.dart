import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class AiAssistantEndpoint extends Endpoint {
  Future<AiAssistantResponse> summarizeStory(
    Session session, {
    required int storyId,
    required LanguageCode language,
  }) async {
    return _runGroundedQuery(
      session,
      storyId: storyId,
      language: language,
      promptInstruction:
          'Provide a concise, engaging summary of this story in ${_langName(language)}.',
    );
  }

  Future<AiAssistantResponse> askAboutStory(
    Session session, {
    required int storyId,
    required String question,
    required LanguageCode language,
  }) async {
    final trimmed = question.trim();
    if (trimmed.isEmpty) {
      throw Exception('Question cannot be empty.');
    }
    if (trimmed.length > 500) {
      throw Exception('Question must be 500 characters or fewer.');
    }

    return _runGroundedQuery(
      session,
      storyId: storyId,
      language: language,
      promptInstruction:
          'Answer the following user question in ${_langName(language)} using ONLY the provided story and sources. '
          'If the story and sources do not contain enough information, say so clearly.\n\n'
          'Question: $trimmed',
    );
  }

  Future<AiAssistantResponse> _runGroundedQuery(
    Session session, {
    required int storyId,
    required LanguageCode language,
    required String promptInstruction,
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
      throw Exception('Only approved stories can be used by the AI assistant.');
    }

    final sources = await StorySource.db.find(
      session,
      where: (t) => t.storyId.equals(storyId),
      orderBy: (t) => t.createdAt,
    );

    final apiKey = session.passwords['geminiApiKey'];
    if (apiKey == null || apiKey.trim().isEmpty) {
      final preview = story.content.length > 220
          ? '${story.content.substring(0, 220)}...'
          : story.content;
      return AiAssistantResponse(
        answerText: preview,
        verificationStatus: story.status,
        evidenceReferences: sources,
        isFallback: true,
        insufficientEvidence: sources.isEmpty,
        notice:
            'AI assistant is not configured on the server. Showing story excerpt.',
      );
    }

    final statusLabel = story.status == StoryStatus.sourceVerified
        ? 'SOURCE_VERIFIED (historical record with supporting references)'
        : 'COMMUNITY_MEMORY (personal/local memory, not independently verified history)';

    final sourceText = sources.isEmpty
        ? 'None provided.'
        : sources
            .map((s) => '- ${s.title}${s.citation != null ? " (${s.citation})" : ""}')
            .join('\n');

    final fullPrompt = 'You are the Travel Diaries AI Story Assistant.\n'
        'Verification Status: $statusLabel\n'
        'Rules:\n'
        '1. Clearly distinguish verified historical facts from community memories.\n'
        '2. Never fabricate source titles, URLs, quotations, or citations.\n'
        '3. Ground your response strictly in the story and sources below.\n\n'
        'Story Title: ${story.title}\n'
        'Story Content: ${story.content}\n'
        'Verified Sources:\n$sourceText\n\n'
        '$promptInstruction';

    try {
      final answer = await _callGemini(apiKey.trim(), fullPrompt);
      return AiAssistantResponse(
        answerText: answer,
        verificationStatus: story.status,
        evidenceReferences: sources,
        isFallback: false,
        insufficientEvidence: sources.isEmpty &&
            story.status == StoryStatus.communityMemory,
      );
    } catch (_) {
      final preview = story.content.length > 220
          ? '${story.content.substring(0, 220)}...'
          : story.content;
      return AiAssistantResponse(
        answerText: preview,
        verificationStatus: story.status,
        evidenceReferences: sources,
        isFallback: true,
        insufficientEvidence: sources.isEmpty,
        notice: 'AI assistant is temporarily unavailable. Showing story excerpt.',
      );
    }
  }

  Future<String> _callGemini(String apiKey, String prompt) async {
    final uri = Uri.parse('https://openrouter.ai/api/v1/chat/completions');
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
    try {
      final request = await client.postUrl(uri).timeout(
            const Duration(seconds: 20),
          );
      request.headers.contentType = ContentType.json;
      request.headers.set('Authorization', 'Bearer $apiKey');
      request.write(
        jsonEncode({
          'model': 'google/gemini-2.0-flash-001',
          'messages': [
            {'role': 'user', 'content': prompt},
          ],
        }),
      );
      final response = await request.close().timeout(
            const Duration(seconds: 20),
          );
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode != 200) {
        throw Exception('AI provider error ${response.statusCode}');
      }
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final text = (decoded['choices'] as List).first['message']['content']
          as String;
      return text.trim();
    } finally {
      client.close();
    }
  }

  String _langName(LanguageCode code) => switch (code) {
        LanguageCode.en => 'English',
        LanguageCode.te => 'Telugu',
        LanguageCode.hi => 'Hindi',
      };

  Future<String> identifyPlaceFromImage(
    Session session, {
    required ByteData imageBytes,
    String mimeType = 'image/jpeg',
  }) async {
    final apiKey = session.passwords['openRouterApiKey'] ??
        session.passwords['geminiApiKey'] ??
        Platform.environment['camerakey'] ??
        Platform.environment['openRouterApiKey'];
    if (apiKey == null || apiKey.trim().isEmpty) {
      return 'AI Place Identification is not configured on the server (missing openRouterApiKey).';
    }

    final base64Image = base64Encode(imageBytes.buffer.asUint8List());
    final uri = Uri.parse('https://openrouter.ai/api/v1/chat/completions');
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
    try {
      final request = await client.postUrl(uri).timeout(
            const Duration(seconds: 20),
          );
      request.headers.contentType = ContentType.json;
      request.headers.set('Authorization', 'Bearer ${apiKey.trim()}');
      request.write(
        jsonEncode({
          'model': 'openai/gpt-4o-mini',
          'messages': [
            {
              'role': 'user',
              'content': [
                {
                  'type': 'text',
                  'text':
                      'Identify this place or landmark. Return ONLY valid JSON with keys: '
                      '"name" (short place name), "latitude" (number), "longitude" (number), '
                      'and "summary" (concise historical and cultural overview).',
                },
                {
                  'type': 'image_url',
                  'image_url': {
                    'url': 'data:$mimeType;base64,$base64Image',
                  },
                },
              ],
            },
          ],
        }),
      );
      final response = await request.close().timeout(
            const Duration(seconds: 20),
          );
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode != 200) {
        return 'Could not identify place (provider error ${response.statusCode}).';
      }
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final text = (decoded['choices'] as List).first['message']['content']
          as String;
      return text.trim();
    } catch (_) {
      return 'Place identification is temporarily unavailable. Please try again.';
    } finally {
      client.close();
    }
  }
}
