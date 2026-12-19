import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';

class ModerationReviewScreen extends StatefulWidget {
  const ModerationReviewScreen({super.key, required this.storyId});

  final int storyId;

  @override
  State<ModerationReviewScreen> createState() => _ModerationReviewScreenState();
}

class _ModerationReviewScreenState extends State<ModerationReviewScreen> {
  late Future<ModerationReviewDetails?> _future;
  final _notesController = TextEditingController();
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _future = client.moderation.getReviewDetails(widget.storyId);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submitDecision(StoryStatus status) async {
    setState(() => _submitting = true);
    try {
      await client.moderation.reviewStory(
        storyId: widget.storyId,
        newStatus: status,
        notes: _notesController.text,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Story updated to ${status.name}.'),
            backgroundColor: AppTheme.forestGreen,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Action failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review Submission')),
      body: FutureBuilder<ModerationReviewDetails?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final review = snapshot.data;
          if (review == null) {
            return const Center(child: Text('Submission not found.'));
          }

          final d = review.details;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                d.story.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 6),
              Text(
                '${d.place.name} (${d.place.latitude.toStringAsFixed(4)}, ${d.place.longitude.toStringAsFixed(4)}) • '
                'by ${d.author.displayName} • ${d.story.originalLanguage.name.toUpperCase()}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Text(d.story.content, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 16),
              Text(
                'Attached Media: ${d.media.length} file(s)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Sources (${d.sources.length})',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (d.sources.isEmpty)
                const Text('No sources provided.')
              else
                ...d.sources.map(
                  (s) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.link),
                    title: Text(s.title),
                    subtitle: Text(s.url ?? s.citation ?? ''),
                  ),
                ),
              const SizedBox(height: 16),
              TextField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Moderator Notes / Rejection Reason',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: _submitting
                        ? null
                        : () => _submitDecision(StoryStatus.sourceVerified),
                    icon: const Icon(Icons.verified),
                    label: const Text('Source Verified'),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: _submitting
                        ? null
                        : () => _submitDecision(StoryStatus.communityMemory),
                    icon: const Icon(Icons.groups),
                    label: const Text('Community Memory'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _submitting
                        ? null
                        : () => _submitDecision(StoryStatus.rejected),
                    icon: const Icon(Icons.cancel_outlined, color: Colors.red),
                    label: const Text('Reject'),
                  ),
                ],
              ),
              if (review.history.isNotEmpty) ...[
                const SizedBox(height: 24),
                Text(
                  'Moderation History',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                ...review.history.map(
                  (log) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      '${log.previousStatus.name} → ${log.newStatus.name}',
                    ),
                    subtitle: Text(log.notes ?? 'No notes'),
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
