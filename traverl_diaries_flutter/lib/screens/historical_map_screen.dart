import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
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
  LatLng? _tappedPoint;

  Future<void> _onMapTap(LatLng point) async {
    setState(() {
      _tappedPoint = point;
      _selectedPlace = Place(
        name: 'Loading place info...',
        description: 'Fetching location details...',
        category: 'Location',
        latitude: point.latitude,
        longitude: point.longitude,
        city: '',
        state: '',
      );
    });

    try {
      final nearby = await client.place.getNearbyPlaces(
        latitude: point.latitude,
        longitude: point.longitude,
        radiusMeters: 250.0,
      );
      if (nearby.isNotEmpty && mounted) {
        setState(() => _selectedPlace = nearby.first);
        return;
      }

      final uri = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=${point.latitude}&lon=${point.longitude}',
      );
      final res = await http.get(uri, headers: {
        'User-Agent': 'TravelDiariesApp/1.0',
      });
      if (res.statusCode == 200 && mounted) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        final addr = (data['address'] as Map<String, dynamic>?) ?? {};
        final name = (data['name'] as String?)?.isNotEmpty == true
            ? data['name'] as String
            : (addr['suburb'] ?? addr['road'] ?? addr['city'] ?? 'Selected Place')
                .toString();
        final city = (addr['city'] ?? addr['town'] ?? addr['county'] ?? '')
            .toString();
        final state = (addr['state'] ?? '').toString();
        final displayName = (data['display_name'] ?? '').toString();

        setState(() {
          _selectedPlace = Place(
            name: name,
            description: displayName.isNotEmpty
                ? displayName
                : 'No additional details available.',
            category: (data['type'] ?? 'Place').toString(),
            latitude: point.latitude,
            longitude: point.longitude,
            city: city,
            state: state,
          );
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _selectedPlace = Place(
            name: 'Selected Location',
            description:
                'Coordinates: ${point.latitude.toStringAsFixed(4)}, ${point.longitude.toStringAsFixed(4)}',
            category: 'Location',
            latitude: point.latitude,
            longitude: point.longitude,
            city: '',
            state: '',
          );
        });
      }
    }
  }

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
                    onTap: (_, point) => _onMapTap(point),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
                      userAgentPackageName: 'com.traverldiaries.app',
                    ),
                    MarkerLayer(
                      markers: [
                        if (_tappedPoint != null)
                          Marker(
                            point: _tappedPoint!,
                            width: 36,
                            height: 36,
                            child: const Icon(
                              Icons.place,
                              color: AppTheme.warmGold,
                              size: 32,
                            ),
                          ),
                        ...places.map(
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
                          ),
                      ],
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
        future: place.id != null
            ? client.story.listStoriesByPlace(place.id!)
            : Future.value(const <Story>[]),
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
              _EarthPlaceImage(
                storyId: firstStory?.id,
                placeName: place.name,
              ),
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
  const _EarthPlaceImage({
    required this.storyId,
    required this.placeName,
  });

  final int? storyId;
  final String placeName;

  Future<ByteData?> _loadStoryImage() async {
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

  Future<String?> _loadWikiImageUrl() async {
    if (placeName.trim().isEmpty || placeName == 'Loading place info...') {
      return null;
    }
    try {
      final encoded = Uri.encodeComponent(placeName.trim());
      final uri = Uri.parse(
        'https://en.wikipedia.org/api/rest_v1/page/summary/$encoded',
      );
      final res = await http.get(uri, headers: {
        'User-Agent': 'TravelDiariesApp/1.0',
      });
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        final thumb = data['thumbnail'] as Map<String, dynamic>?;
        return thumb?['source'] as String?;
      }
    } catch (_) {}
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      width: double.infinity,
      child: FutureBuilder<ByteData?>(
        future: _loadStoryImage(),
        builder: (context, snap) {
          if (snap.hasData && snap.data != null) {
            return Image.memory(
              snap.data!.buffer.asUint8List(),
              fit: BoxFit.cover,
            );
          }
          return FutureBuilder<String?>(
            future: _loadWikiImageUrl(),
            builder: (context, wikiSnap) {
              if (wikiSnap.hasData && wikiSnap.data != null) {
                return Image.network(
                  wikiSnap.data!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => _placeholder(),
                );
              }
              return _placeholder();
            },
          );
        },
      ),
    );
  }

  Widget _placeholder() {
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
  }
}
