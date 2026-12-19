import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';

class SavedStoriesScreen extends StatefulWidget {
  const SavedStoriesScreen({super.key});

  @override
  State<SavedStoriesScreen> createState() => _SavedStoriesScreenState();
}

class _SavedStoriesScreenState extends State<SavedStoriesScreen> {
  late Future<List<StoryDetails>> _future;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    setState(() {
      _future = client.story.listBookmarkedStories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Stories'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _reload),
        ],
      ),
      body: FutureBuilder<List<StoryDetails>>(
        future: _future,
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
                    Text('Could not load saved stories: ${snapshot.error}'),
                    const SizedBox(height: 12),
                    FilledButton(onPressed: _reload, child: const Text('Retry')),
                  ],
                ),
              ),
            );
          }

          final items = snapshot.data ?? const <StoryDetails>[];
          if (items.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No saved stories yet. Tap the bookmark icon on any story to save it here.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final d = items[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(d.story.title),
                  subtitle: Text(
                    '${d.place.name} • ${d.place.category} • ${d.story.status.name}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.bookmark_remove_outlined,
                      color: AppTheme.mutedTerracotta,
                    ),
                    tooltip: 'Remove Bookmark',
                    onPressed: () async {
                      await client.story.toggleBookmark(d.story.id!);
                      _reload();
                    },
                  ),
                  onTap: d.story.id != null
                      ? () => context.push('/story/${d.story.id}')
                      : null,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
