import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class StoryDetailsScreen extends ConsumerStatefulWidget {
  const StoryDetailsScreen({super.key, required this.storyId});

  final int storyId;

  @override
  ConsumerState<StoryDetailsScreen> createState() => _StoryDetailsScreenState();
}

class _StoryDetailsScreenState extends ConsumerState<StoryDetailsScreen> {
  late Future<StoryDetails?> _detailsFuture;
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;
  bool _audioLoaded = false;
  String? _audioError;
  int _currentImageIndex = 0;
  bool? _bookmarkedOverride;
  TranslationResult? _translation;
  bool _translating = false;
  final Map<String, Future<ByteData?>> _imageFutures = {};

  Future<ByteData?> _getImageFuture(String storagePath) {
    return _imageFutures.putIfAbsent(
      storagePath,
      () => client.story.getMediaBytes(
        storyId: widget.storyId,
        storagePath: storagePath,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _detailsFuture = client.story.getStoryDetails(widget.storyId);
    _audioPlayer.playerStateStream.listen((state) {
      if (!mounted) return;
      setState(() {
        _isPlaying = state.playing;
        if (state.processingState == ProcessingState.completed) {
          _isPlaying = false;
        }
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _selectLanguage(LanguageCode lang) async {
    ref.read(selectedLanguageProvider.notifier).state = lang;
    setState(() => _translating = true);
    try {
      final result = await client.story.getStoryTranslation(
        storyId: widget.storyId,
        targetLanguage: lang,
      );
      if (mounted) {
        setState(() => _translation = result);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Translation failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _translating = false);
    }
  }

  Future<void> _toggleAudio(String storagePath) async {
    try {
      if (!_audioLoaded) {
        final bytes = await client.story.getMediaBytes(
          storyId: widget.storyId,
          storagePath: storagePath,
        );
        if (bytes == null) {
          if (mounted) {
            setState(() => _audioError = 'Audio file not found.');
          }
          return;
        }
        await _audioPlayer.setAudioSource(
          _BytesAudioSource(bytes.buffer.asUint8List()),
        );
        _audioLoaded = true;
      }
      if (_isPlaying) {
        await _audioPlayer.pause();
      } else {
        await _audioPlayer.play();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _audioError = 'Could not play audio: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Story Details')),
      body: FutureBuilder<StoryDetails?>(
        future: _detailsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error loading story: ${snapshot.error}'),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () {
                        setState(() {
                          _detailsFuture =
                              client.story.getStoryDetails(widget.storyId);
                        });
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final details = snapshot.data;
          if (details == null) {
            return const Center(child: Text('Story not found.'));
          }

          final isBookmarked = _bookmarkedOverride ?? details.isBookmarked;
          final activeLang = ref.watch(selectedLanguageProvider);
          final displayTitle = _translation?.title ?? details.story.title;
          final displayContent = _translation?.content ?? details.story.content;

          final images = details.media
              .where((m) => m.mediaType == MediaType.image)
              .toList();
          final audio = details.media
              .where((m) => m.mediaType == MediaType.audio)
              .firstOrNull;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _StatusBanner(status: details.story.status),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: LanguageCode.values.map((lang) {
                  return ChoiceChip(
                    label: Text(lang.name.toUpperCase()),
                    selected: activeLang == lang,
                    onSelected: _translating ? null : (_) => _selectLanguage(lang),
                  );
                }).toList(),
              ),
              if (_translating) ...[
                const SizedBox(height: 8),
                const LinearProgressIndicator(),
              ] else if (_translation != null && !_translation!.isTranslated) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.warmGold.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _translation!.statusMessage ??
                        'Showing original language.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Text(
                displayTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton.filledTonal(
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  ),
                  tooltip: isBookmarked ? 'Remove Bookmark' : 'Save Story',
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      final next =
                          await client.story.toggleBookmark(widget.storyId);
                      if (mounted) {
                        setState(() => _bookmarkedOverride = next);
                      }
                    } catch (e) {
                      if (mounted) {
                        messenger.showSnackBar(
                          SnackBar(content: Text('Bookmark failed: $e')),
                        );
                      }
                    }
                  },
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  Chip(
                    avatar: const Icon(Icons.place_outlined, size: 16),
                    label: Text(details.place.name),
                  ),
                  Chip(
                    avatar: const Icon(Icons.category_outlined, size: 16),
                    label: Text(details.place.category),
                  ),
                  Chip(
                    avatar: const Icon(Icons.person_outline, size: 16),
                    label: Text(details.author.displayName),
                  ),
                  Chip(
                    avatar: const Icon(Icons.translate, size: 16),
                    label: Text(details.story.originalLanguage.name.toUpperCase()),
                  ),
                ],
              ),
              if (images.isNotEmpty) ...[
                const SizedBox(height: 16),
                SizedBox(
                  height: 220,
                  child: PageView.builder(
                    itemCount: images.length,
                    onPageChanged: (i) => setState(() => _currentImageIndex = i),
                    itemBuilder: (context, index) {
                      return FutureBuilder<ByteData?>(
                        future: _getImageFuture(images[index].storagePath),
                        builder: (context, byteSnap) {
                          if (byteSnap.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (byteSnap.hasError || byteSnap.data == null) {
                            return Container(
                              color: AppTheme.subtleBorder,
                              child: const Center(
                                child: Icon(Icons.broken_image_outlined),
                              ),
                            );
                          }
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.memory(
                              byteSnap.data!.buffer.asUint8List(),
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                if (images.length > 1)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Center(
                      child: Text(
                        'Photo ${_currentImageIndex + 1} of ${images.length}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ),
              ],
              if (audio != null) ...[
                const SizedBox(height: 16),
                Card(
                  child: ListTile(
                    leading: IconButton(
                      icon: Icon(
                        _isPlaying
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_fill,
                        color: AppTheme.mutedTerracotta,
                        size: 36,
                      ),
                      onPressed: () => _toggleAudio(audio.storagePath),
                    ),
                    title: const Text('Audio Narration'),
                    subtitle: Text(
                      _audioError ??
                          (audio.durationSeconds != null
                              ? '${audio.durationSeconds}s recording'
                              : 'Tap to play'),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Text(
                displayContent,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              if (details.story.status == StoryStatus.sourceVerified ||
                  details.story.status == StoryStatus.communityMemory) ...[
                const SizedBox(height: 16),
                FilledButton.tonalIcon(
                  onPressed: () => context.push('/ai/${widget.storyId}'),
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('AI Summarize & Ask'),
                ),
              ],
              if (details.sources.isNotEmpty) ...[
                const SizedBox(height: 24),
                Text(
                  'Sources & References',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                ...details.sources.map(
                  (src) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const Icon(
                        Icons.verified_outlined,
                        color: AppTheme.forestGreen,
                      ),
                      title: Text(src.title),
                      subtitle: Text(
                        [src.citation, src.url]
                            .where((e) => e != null && e.isNotEmpty)
                            .join(' • '),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.status});

  final StoryStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, color, icon) = switch (status) {
      StoryStatus.sourceVerified => (
          'Source Verified Historical Record',
          AppTheme.forestGreen,
          Icons.verified,
        ),
      StoryStatus.communityMemory => (
          'Community Memory',
          AppTheme.warmGold,
          Icons.groups_outlined,
        ),
      StoryStatus.pendingReview => (
          'Pending Moderator Review',
          AppTheme.mutedTerracotta,
          Icons.hourglass_top,
        ),
      StoryStatus.rejected => (
          'Rejected',
          Colors.red.shade700,
          Icons.cancel_outlined,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _BytesAudioSource extends StreamAudioSource {
  _BytesAudioSource(this._bytes);

  final Uint8List _bytes;

  @override
  Future<StreamAudioResponse> request([int? start, int? end]) async {
    final s = start ?? 0;
    final e = end ?? _bytes.length;
    return StreamAudioResponse(
      sourceLength: _bytes.length,
      contentLength: e - s,
      offset: s,
      stream: Stream.value(_bytes.sublist(s, e)),
      contentType: 'audio/mp4',
    );
  }
}
