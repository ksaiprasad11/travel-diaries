import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../providers/app_providers.dart';
import '../services/place_identifier.dart';
import '../theme/app_theme.dart';

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placesAsync = ref.watch(placesProvider);
    final storiesAsync = ref.watch(approvedStoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Diaries'),
        actions: [
          IconButton(
            icon: const Icon(Icons.photo_camera_outlined),
            tooltip: 'Identify Place from Photo',
            onPressed: () => identifyPlaceFromPhoto(context, ref),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            tooltip: 'Contribute Story',
            onPressed: () => context.push('/contribute'),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: () {
              ref.invalidate(placesProvider);
              ref.invalidate(approvedStoriesProvider);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(placesProvider);
          ref.invalidate(approvedStoriesProvider);
          await Future.wait([
            ref.read(placesProvider.future),
            ref.read(approvedStoriesProvider.future),
          ]);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Every place has a story. Discover yours.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Featured Places',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            placesAsync.when(
              data: (places) => _PlacesSection(places: places),
              loading: () => const _LoadingCard(label: 'Loading places...'),
              error: (err, _) => _ErrorCard(
                message: 'Could not load places: $err',
                onRetry: () => ref.invalidate(placesProvider),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Recent Stories',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            storiesAsync.when(
              data: (stories) => _StoriesSection(stories: stories),
              loading: () => const _LoadingCard(label: 'Loading stories...'),
              error: (err, _) => _ErrorCard(
                message: 'Could not load stories: $err',
                onRetry: () => ref.invalidate(approvedStoriesProvider),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlacesSection extends StatelessWidget {
  const _PlacesSection({required this.places});

  final List<Place> places;

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) {
      return const _EmptyCard(
        icon: Icons.place_outlined,
        message: 'No places added yet. Seed or add a place to begin.',
      );
    }
    return Column(
      children: places.map((place) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppTheme.forestGreen,
              foregroundColor: Colors.white,
              child: Icon(Icons.account_balance_outlined),
            ),
            title: Text(place.name),
            subtitle: Text('${place.city}, ${place.state} • ${place.category}'),
          ),
        );
      }).toList(),
    );
  }
}

class _StoriesSection extends StatelessWidget {
  const _StoriesSection({required this.stories});

  final List<Story> stories;

  @override
  Widget build(BuildContext context) {
    if (stories.isEmpty) {
      return const _EmptyCard(
        icon: Icons.auto_stories_outlined,
        message: 'No approved stories yet. Stories will appear here once reviewed.',
      );
    }
    return Column(
      children: stories.map((story) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: story.id != null
                ? () => context.push('/story/${story.id}')
                : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    story.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    story.content,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 14),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.mutedText),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style: const TextStyle(color: AppTheme.mutedTerracotta),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
