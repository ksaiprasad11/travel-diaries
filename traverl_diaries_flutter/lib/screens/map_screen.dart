import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../providers/map_providers.dart';
import '../theme/app_theme.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final MapController _mapController = MapController();
  bool _simulateMode = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(locationStateProvider.notifier).requestAndFetchLocation(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeLoc = ref.watch(activeLocationProvider);
    final locState = ref.watch(locationStateProvider);
    final simulated = ref.watch(simulatedLocationProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider) ?? 'All';
    final placesAsync = ref.watch(filteredPlacesProvider);
    final nearbyAsync = ref.watch(nearbyPlacesProvider);

    ref.listen<AsyncValue<List<Place>>>(nearbyPlacesProvider, (_, next) {
      next.whenData((nearby) {
        if (nearby.isEmpty) return;
        final notified = ref.read(notifiedPlaceIdsProvider);
        final fresh = nearby.where((p) => p.id != null && !notified.contains(p.id)).toList();
        if (fresh.isEmpty) return;

        ref.read(notifiedPlaceIdsProvider.notifier).state = {
          ...notified,
          ...fresh.map((p) => p.id!),
        };

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Nearby story discovered: ${fresh.first.name}',
              ),
              backgroundColor: AppTheme.forestGreen,
              action: SnackBarAction(
                label: 'View',
                textColor: Colors.white,
                onPressed: () => _showPlaceSheet(context, fresh.first),
              ),
            ),
          );
        }
      });
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Story Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.directions_walk),
            tooltip: 'Walk Mode',
            onPressed: () => context.push('/walk'),
          ),
          IconButton(
            icon: Icon(
              _simulateMode ? Icons.touch_app : Icons.my_location_outlined,
              color: _simulateMode ? AppTheme.mutedTerracotta : null,
            ),
            tooltip: _simulateMode
                ? 'Tap map to simulate location (ON)'
                : 'Simulate location mode',
            onPressed: () {
              setState(() => _simulateMode = !_simulateMode);
            },
          ),
          if (simulated != null)
            IconButton(
              icon: const Icon(Icons.gps_fixed),
              tooltip: 'Reset to GPS',
              onPressed: () {
                ref.read(simulatedLocationProvider.notifier).state = null;
                _mapController.move(activeLoc, 15);
              },
            ),
        ],
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: activeLoc,
              initialZoom: 15,
              onTap: (_, latLng) {
                if (_simulateMode) {
                  ref.read(simulatedLocationProvider.notifier).state = latLng;
                  setState(() => _simulateMode = false);
                }
              },
              onLongPress: (_, latLng) {
                ref.read(simulatedLocationProvider.notifier).state = latLng;
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.traverldiaries.app',
              ),
              CircleLayer(
                circles: [
                  CircleMarker(
                    point: activeLoc,
                    radius: 100,
                    useRadiusInMeter: true,
                    color: AppTheme.forestGreen.withValues(alpha: 0.14),
                    borderColor: AppTheme.forestGreen,
                    borderStrokeWidth: 2,
                  ),
                ],
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: activeLoc,
                    width: 36,
                    height: 36,
                    child: Icon(
                      simulated != null ? Icons.person_pin_circle : Icons.my_location,
                      color: simulated != null
                          ? AppTheme.mutedTerracotta
                          : AppTheme.forestGreen,
                      size: 32,
                    ),
                  ),
                  ...?placesAsync.valueOrNull?.map(
                    (place) => Marker(
                      point: LatLng(place.latitude, place.longitude),
                      width: 40,
                      height: 40,
                      child: GestureDetector(
                        onTap: () => _showPlaceSheet(context, place),
                        child: const Icon(
                          Icons.location_on,
                          color: AppTheme.mutedTerracotta,
                          size: 36,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: placeCategories.map((cat) {
                      final isSelected = selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(cat),
                          selected: isSelected,
                          onSelected: (_) {
                            ref.read(selectedCategoryProvider.notifier).state =
                                cat == 'All' ? null : cat;
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                if (locState.errorMessage != null && simulated == null)
                  Card(
                    margin: const EdgeInsets.only(top: 8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_off,
                            size: 18,
                            color: AppTheme.mutedTerracotta,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              locState.errorMessage!,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                          TextButton(
                            onPressed: () => setState(() => _simulateMode = true),
                            child: const Text('Simulate'),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_simulateMode)
                  Card(
                    color: AppTheme.deepCharcoal,
                    margin: const EdgeInsets.only(top: 8),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: Text(
                        'Tap anywhere on the map to simulate your location',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (nearbyAsync.valueOrNull != null && nearbyAsync.valueOrNull!.isNotEmpty)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.explore,
                    color: AppTheme.forestGreen,
                  ),
                  title: Text(
                    '${nearbyAsync.valueOrNull!.length} place(s) within 100m',
                  ),
                  subtitle: Text(nearbyAsync.valueOrNull!.first.name),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showPlaceSheet(
                    context,
                    nearbyAsync.valueOrNull!.first,
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () async {
          await ref
              .read(locationStateProvider.notifier)
              .requestAndFetchLocation();
          final loc = ref.read(activeLocationProvider);
          _mapController.move(loc, 15);
        },
        child: const Icon(Icons.gps_fixed),
      ),
    );
  }

  void _showPlaceSheet(BuildContext context, Place place) {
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
                  const SizedBox(height: 4),
                  Text(
                    '${place.city}, ${place.state} • ${place.category}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(place.description),
                  const SizedBox(height: 16),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const LinearProgressIndicator()
                  else if (stories.isEmpty)
                    const Text('No approved stories for this place yet.')
                  else
                    ...stories.take(3).map(
                          (s) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.auto_stories_outlined),
                            title: Text(s.title),
                            subtitle: Text(
                              s.content,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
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
