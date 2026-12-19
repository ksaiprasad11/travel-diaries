import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../providers/map_providers.dart';
import '../theme/app_theme.dart';

class HistoricalMapScreen extends ConsumerWidget {
  const HistoricalMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeLoc = ref.watch(activeLocationProvider);
    final placesAsync = ref.watch(filteredPlacesProvider);
    final places = placesAsync.valueOrNull ?? const <Place>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('2D Historical Map'),
      ),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: activeLoc,
              initialZoom: 13.5,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.traverldiaries.app',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: activeLoc,
                    width: 36,
                    height: 36,
                    child: const Icon(
                      Icons.my_location,
                      color: AppTheme.forestGreen,
                      size: 28,
                    ),
                  ),
                  ...places.map(
                    (place) => Marker(
                      point: LatLng(place.latitude, place.longitude),
                      width: 40,
                      height: 40,
                      child: GestureDetector(
                        onTap: () => _showPlaceStories(context, place),
                        child: const Icon(
                          Icons.account_balance,
                          color: AppTheme.mutedTerracotta,
                          size: 32,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (places.isNotEmpty)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: SizedBox(
                height: 112,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: places.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final place = places[index];
                    return SizedBox(
                      width: 220,
                      child: Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => _showPlaceStories(context, place),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  place.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${place.city} • ${place.category}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showPlaceStories(BuildContext context, Place place) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return FutureBuilder<List<Story>>(
          future: client.story.listStoriesByPlace(place.id!),
          builder: (context, snapshot) {
            final stories = snapshot.data ?? const <Story>[];
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(place.description),
                  const SizedBox(height: 12),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const LinearProgressIndicator()
                  else if (stories.isEmpty)
                    const Text('No approved stories for this place yet.')
                  else
                    ...stories.take(3).map(
                          (s) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(
                              Icons.auto_stories_outlined,
                              color: AppTheme.mutedTerracotta,
                            ),
                            title: Text(s.title),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: s.id != null
                                ? () {
                                    Navigator.pop(context);
                                    context.push('/story/${s.id}');
                                  }
                                : null,
                          ),
                        ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
