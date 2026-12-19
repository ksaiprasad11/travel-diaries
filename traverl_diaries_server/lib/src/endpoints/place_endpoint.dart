import 'dart:math' as math;
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class PlaceEndpoint extends Endpoint {
  Future<List<Place>> listPlaces(
    Session session, {
    String? category,
    int limit = 50,
  }) async {
    return Place.db.find(
      session,
      where: category != null && category.isNotEmpty
          ? (t) => t.category.equals(category)
          : null,
      orderBy: (t) => t.createdAt,
      limit: limit,
    );
  }

  Future<Place?> getPlaceById(Session session, int id) async {
    return Place.db.findById(session, id);
  }

  Future<List<Place>> getNearbyPlaces(
    Session session, {
    required double latitude,
    required double longitude,
    double radiusMeters = 100.0,
  }) async {
    final latDelta = radiusMeters / 111320.0;
    final cosLat = math.cos(_degToRad(latitude)).abs().clamp(0.01, 1.0);
    final lonDelta = radiusMeters / (111320.0 * cosLat);

    final minLat = (latitude - latDelta).clamp(-90.0, 90.0);
    final maxLat = (latitude + latDelta).clamp(-90.0, 90.0);
    final minLon = (longitude - lonDelta).clamp(-180.0, 180.0);
    final maxLon = (longitude + lonDelta).clamp(-180.0, 180.0);

    final candidates = await Place.db.find(
      session,
      where: (t) =>
          t.latitude.between(minLat, maxLat) &
          t.longitude.between(minLon, maxLon),
    );

    return candidates.where((place) {
      final distance = _haversineMeters(
        latitude,
        longitude,
        place.latitude,
        place.longitude,
      );
      return distance <= radiusMeters;
    }).toList();
  }

  double _haversineMeters(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusMeters = 6371000.0;
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_degToRad(lat1)) *
            math.cos(_degToRad(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusMeters * c;
  }

  double _degToRad(double deg) => deg * (math.pi / 180.0);
}
