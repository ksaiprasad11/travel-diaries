import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../providers/map_providers.dart';
import '../theme/app_theme.dart';

class HistoricalMapScreen extends ConsumerStatefulWidget {
  const HistoricalMapScreen({super.key});

  @override
  ConsumerState<HistoricalMapScreen> createState() =>
      _HistoricalMapScreenState();
}

class _HistoricalMapScreenState extends ConsumerState<HistoricalMapScreen> {
  static const _eras = [1985, 2000, 2010, 2013, 2020, 2025];
  int _eraIndex = 3; // 2013
  Place? _selectedPlace;

  @override
  Widget build(BuildContext context) {
    final activeLoc = ref.watch(activeLocationProvider);
    final places =
        ref.watch(filteredPlacesProvider).valueOrNull ?? const <Place>[];

    return Scaffold(
      backgroundColor: AppTheme.deepCharcoal,
      appBar: AppBar(
        backgroundColor: AppTheme.deepCharcoal,
        foregroundColor: Colors.white,
        title: const Text('Historical Imagery'),
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF1F2421),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.history, color: Colors.white70, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Era: ${_eras[_eraIndex]}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Expanded(
                  child: Slider(
                    value: _eraIndex.toDouble(),
                    min: 0,
                    max: (_eras.length - 1).toDouble(),
                    divisions: _eras.length - 1,
                    label: '${_eras[_eraIndex]}',
                    activeColor: AppTheme.warmGold,
                    onChanged: (v) => setState(() => _eraIndex = v.round()),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  options: MapOptions(
                    initialCenter: activeLoc,
                    initialZoom: 14.5,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
                      userAgentPackageName: 'com.traverldiaries.app',
                    ),
                    MarkerLayer(
                      markers: places
                          .map(
                            (place) => Marker(
                              point: LatLng(place.latitude, place.longitude),
                              width: 40,
                              height: 40,
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => _selectedPlace = place),
                                child: const Icon(
                                  Icons.location_on,
                                  color: Colors.redAccent,
                                  size: 36,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
                if (_selectedPlace != null)
                  Positioned(
                    top: 16,
                    right: 16,
                    bottom: 16,
                    width: 340,
                    child: _EarthPlaceCard(
                      place: _selectedPlace!,
                      onClose: () => setState(() => _selectedPlace = null),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EarthPlaceCard extends StatelessWidget {
  const _EarthPlaceCard({required this.place, required this.onClose});

  final Place place;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF1E2220),
      borderRadius: BorderRadius.circular(16),
      elevation: 8,
      clipBehavior: Clip.antiAlias,
      child: FutureBuilder<List<Story>>(
        future: client.story.listStoriesByPlace(place.id!),
        builder: (context, snapshot) {
          final stories = snapshot.data ?? const <Story>[];
          final firstStory = stories.firstOrNull;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: Colors.white70,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        place.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70, size: 18),
                      onPressed: onClose,
                    ),
                  ],
                ),
              ),
              _EarthPlaceImage(storyId: firstStory?.id),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(14),
                  children: [
                    Text(
                      '${place.city}, ${place.state} • ${place.category}',
                      style: const TextStyle(
                        color: AppTheme.warmGold,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      place.description,
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Coordinates: ${place.latitude.toStringAsFixed(4)}, ${place.longitude.toStringAsFixed(4)}',
                      style: const TextStyle(color: Colors.white54, fontSize: 11),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Stories',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (snapshot.connectionState == ConnectionState.waiting)
                      const LinearProgressIndicator()
                    else if (stories.isEmpty)
                      const Text(
                        'No approved stories yet.',
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      )
                    else
                      ...stories.map(
                        (s) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.auto_stories_outlined,
                            color: AppTheme.warmGold,
                            size: 20,
                          ),
                          title: Text(
                            s.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                          subtitle: Text(
                            s.content,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 12,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: Colors.white54,
                          ),
                          onTap: s.id != null
                              ? () => context.push('/story/${s.id}')
                              : null,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _EarthPlaceImage extends StatelessWidget {
  const _EarthPlaceImage({required this.storyId});

  final int? storyId;

  Future<ByteData?> _loadImage() async {
    if (storyId == null) return null;
    final details = await client.story.getStoryDetails(storyId!);
    final img = details?.media
        .where((m) => m.mediaType == MediaType.image)
        .firstOrNull;
    if (img == null) return null;
    return client.story.getMediaBytes(
      storyId: storyId!,
      storagePath: img.storagePath,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      width: double.infinity,
      child: FutureBuilder<ByteData?>(
        future: _loadImage(),
        builder: (context, snap) {
          if (snap.hasData && snap.data != null) {
            return Image.memory(
              snap.data!.buffer.asUint8List(),
              fit: BoxFit.cover,
            );
          }
          return Container(
            color: const Color(0xFF2B312E),
            child: const Center(
              child: Icon(
                Icons.account_balance,
                color: Colors.white38,
                size: 44,
              ),
            ),
          );
        },
      ),
    );
  }
}
