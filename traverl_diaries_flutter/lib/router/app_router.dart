import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/admin_moderation_screen.dart';
import '../screens/ai_assistant_screen.dart';
import '../screens/contribute_story_screen.dart';
import '../screens/explore_screen.dart';
import '../screens/historical_map_screen.dart';
import '../screens/map_screen.dart';
import '../screens/moderation_review_screen.dart';
import '../screens/placeholder_screens.dart';
import '../screens/profile_screen.dart';
import '../screens/saved_stories_screen.dart';
import '../screens/story_details_screen.dart';
import '../screens/walk_mode_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/explore',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/contribute',
      builder: (context, state) => const ContributeStoryScreen(),
    ),
    GoRoute(
      path: '/admin',
      builder: (context, state) => const AdminModerationScreen(),
    ),
    GoRoute(
      path: '/admin/review/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return ModerationReviewScreen(storyId: id);
      },
    ),
    GoRoute(
      path: '/historical-map',
      builder: (context, state) => const HistoricalMapScreen(),
    ),
    GoRoute(
      path: '/walk',
      builder: (context, state) => const WalkModeScreen(),
    ),
    GoRoute(
      path: '/ai/:storyId',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['storyId'] ?? '') ?? 0;
        return AiAssistantScreen(storyId: id);
      },
    ),
    GoRoute(
      path: '/story/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return StoryDetailsScreen(storyId: id);
      },
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return _MainShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/explore',
              builder: (context, state) => const ExploreScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/map',
              builder: (context, state) => const MapScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/saved',
              builder: (context, state) => const SavedStoriesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class _MainShell extends StatelessWidget {
  const _MainShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
