import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../providers/app_providers.dart';
import '../providers/map_providers.dart';
import '../services/narration_service.dart';
import '../theme/app_theme.dart';

class WalkModeScreen extends ConsumerStatefulWidget {
  const WalkModeScreen({super.key});

  @override
  ConsumerState<WalkModeScreen> createState() => _WalkModeScreenState();
}

class _WalkModeScreenState extends ConsumerState<WalkModeScreen>
    with WidgetsBindingObserver {
  final NarrationService _narration = NarrationService();
  bool _narrating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _narration.stop();
      if (mounted) setState(() => _narrating = false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _narration.dispose();
    super.dispose();
  }

  Future<void> _narrate(Story story) async {
    if (_narrating) {
      await _narration.stop();
      if (mounted) setState(() => _narrating = false);
      return;
    }
    final lang = ref.read(selectedLanguageProvider);
    final supported = await _narration.isLanguageSupported(lang);
    if (!supported && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Voice for ${lang.name.toUpperCase()} is not available on this device.',
          ),
        ),
      );
      return;
    }
    if (mounted) setState(() => _narrating = true);
    await _narration.speak('${story.title}. ${story.content}', lang);
  }

  @override
  Widget build(BuildContext context) {
    final loc = ref.watch(activeLocationProvider);
    final nearbyAsync = ref.watch(nearbyPlacesProvider);
    final simulated = ref.watch(simulatedLocationProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Walk Mode'),
        actions: [
          if (_narrating)
            IconButton(
              icon: const Icon(Icons.stop_circle_outlined),
              tooltip: 'Stop Narration',
              onPressed: () async {
                await _narration.stop();
                if (mounted) setState(() => _narrating = false);
              },
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: Icon(
                simulated != null ? Icons.person_pin_circle : Icons.directions_walk,
                color: AppTheme.forestGreen,
              ),
              title: Text(
                simulated != null
                    ? 'Simulated Walk Location'
                    : 'Live GPS Walk Mode',
              ),
              subtitle: Text(
                '${loc.latitude.toStringAsFixed(4)}, ${loc.longitude.toStringAsFixed(4)} • 100m radius',
              ),
              trailing: TextButton(
                onPressed: () => ref
                    .read(locationStateProvider.notifier)
                    .requestAndFetchLocation(),
                child: const Text('Refresh GPS'),
              ),
            ),
          ),
          const SizedBox(height: 16),
          nearbyAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Text('Location error: $err'),
            data: (places) {
              if (places.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'No approved stories within 100m. Walk closer to a heritage site or simulate a location on the Story Map.',
                    ),
                  ),
                );
              }
              return Column(
                children: places.map((place) {
                  return FutureBuilder<List<Story>>(
                    future: client.story.listStoriesByPlace(place.id!),
                    builder: (context, snap) {
                      final stories = snap.data ?? const <Story>[];
                      if (stories.isEmpty) return const SizedBox.shrink();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            place.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          ...stories.map(
                            (story) => Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      story.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      story.content,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        FilledButton.tonalIcon(
                                          onPressed: () => _narrate(story),
                                          icon: Icon(
                                            _narrating
                                                ? Icons.stop
                                                : Icons.volume_up_outlined,
                                          ),
                                          label: Text(
                                            _narrating ? 'Stop' : 'Narrate',
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        TextButton(
                                          onPressed: story.id != null
                                              ? () => context.push(
                                                    '/story/${story.id}',
                                                  )
                                              : null,
                                          child: const Text('Open Story'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
