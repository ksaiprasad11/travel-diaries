import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';

final selectedLanguageProvider = StateProvider<LanguageCode>(
  (ref) => LanguageCode.en,
);

final placesProvider = FutureProvider<List<Place>>((ref) async {
  return client.place.listPlaces(limit: 50);
});

final approvedStoriesProvider = FutureProvider<List<Story>>((ref) async {
  return client.story.listApprovedStories(limit: 50);
});
