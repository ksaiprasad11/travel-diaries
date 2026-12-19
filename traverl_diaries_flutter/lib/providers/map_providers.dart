import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';

/// Default center (Charminar, Hyderabad) when GPS is unavailable.
const defaultMapCenter = LatLng(17.3616, 78.4747);

const placeCategories = ['All', 'Heritage', 'Culture', 'Memory', 'Nature'];

final selectedCategoryProvider = StateProvider<String?>((ref) => null);

/// Manual location override for hackathon demonstrations.
final simulatedLocationProvider = StateProvider<LatLng?>((ref) => null);

enum LocationStatus { initial, loading, granted, denied, deniedForever, serviceDisabled }

class LocationState {
  const LocationState({
    this.status = LocationStatus.initial,
    this.position,
    this.errorMessage,
  });

  final LocationStatus status;
  final LatLng? position;
  final String? errorMessage;
}

class LocationNotifier extends StateNotifier<LocationState> {
  LocationNotifier() : super(const LocationState());

  Future<void> requestAndFetchLocation() async {
    state = const LocationState(status: LocationStatus.loading);

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      state = const LocationState(
        status: LocationStatus.serviceDisabled,
        errorMessage: 'Location services are disabled. Enable GPS or use Simulate Location.',
      );
      return;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        state = const LocationState(
          status: LocationStatus.denied,
          errorMessage: 'Location permission denied. You can still browse or simulate a location.',
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      state = const LocationState(
        status: LocationStatus.deniedForever,
        errorMessage: 'Location permission permanently denied. Enable it in settings or simulate a location.',
      );
      return;
    }

    final pos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 25,
      ),
    );
    state = LocationState(
      status: LocationStatus.granted,
      position: LatLng(pos.latitude, pos.longitude),
    );
  }
}

final locationStateProvider =
    StateNotifierProvider<LocationNotifier, LocationState>((ref) {
  return LocationNotifier();
});

final activeLocationProvider = Provider<LatLng>((ref) {
  final simulated = ref.watch(simulatedLocationProvider);
  if (simulated != null) return simulated;
  final gps = ref.watch(locationStateProvider).position;
  return gps ?? defaultMapCenter;
});

final filteredPlacesProvider = FutureProvider<List<Place>>((ref) async {
  final category = ref.watch(selectedCategoryProvider);
  return client.place.listPlaces(
    category: category == 'All' ? null : category,
    limit: 100,
  );
});

final nearbyPlacesProvider = FutureProvider<List<Place>>((ref) async {
  final loc = ref.watch(activeLocationProvider);
  return client.place.getNearbyPlaces(
    latitude: loc.latitude,
    longitude: loc.longitude,
    radiusMeters: 100.0,
  );
});

/// Tracks place IDs already notified in this session to prevent duplicate alerts.
final notifiedPlaceIdsProvider = StateProvider<Set<int>>((ref) => {});

/// Tracks story IDs already announced in Walk Mode to prevent duplicate narration.
final notifiedStoryIdsProvider = StateProvider<Set<int>>((ref) => {});
