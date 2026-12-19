import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';
import 'sign_in_screen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late Future<UserProfile?> _profileFuture;
  late Future<List<Story>> _submissionsFuture;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    setState(() {
      _profileFuture = client.userProfile.getCurrentProfile();
      _submissionsFuture = client.story.listMySubmissions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!client.auth.isAuthenticated) {
      return Scaffold(
        appBar: AppBar(title: const Text('Profile & Sign In')),
        body: SignInScreen(
          child: const SizedBox.shrink(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _reload),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sign Out',
            onPressed: () async {
              await client.auth.signOutDevice();
              if (mounted) _reload();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FutureBuilder<UserProfile?>(
            future: _profileFuture,
            builder: (context, snapshot) {
              final profile = snapshot.data;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile?.displayName ?? 'Guest Traveler',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile != null
                            ? 'Preferred Language: ${profile.preferredLanguage.name.toUpperCase()}'
                            : 'Sign in to submit stories and save bookmarks.',
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: LanguageCode.values.map((lang) {
                          final selected =
                              ref.watch(selectedLanguageProvider) == lang;
                          return ChoiceChip(
                            label: Text(lang.name.toUpperCase()),
                            selected: selected,
                            onSelected: (_) async {
                              ref
                                  .read(selectedLanguageProvider.notifier)
                                  .state = lang;
                              if (profile != null) {
                                await client.userProfile.upsertProfile(
                                  displayName: profile.displayName,
                                  preferredLanguage: lang,
                                  bio: profile.bio,
                                );
                                _reload();
                              }
                            },
                          );
                        }).toList(),
                      ),
                      if (profile?.isModerator == true) ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () => context.push('/admin'),
                          icon: const Icon(Icons.admin_panel_settings_outlined),
                          label: const Text('Open Admin Moderation'),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          Text(
            'My Submissions',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          FutureBuilder<List<Story>>(
            future: _submissionsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final stories = snapshot.data ?? const <Story>[];
              if (stories.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text('You have not submitted any stories yet.'),
                  ),
                );
              }
              return Column(
                children: stories.map((story) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      title: Text(story.title),
                      subtitle: Text(story.status.name),
                      trailing: Icon(
                        Icons.circle,
                        size: 12,
                        color: switch (story.status) {
                          StoryStatus.sourceVerified => AppTheme.forestGreen,
                          StoryStatus.communityMemory => AppTheme.warmGold,
                          StoryStatus.pendingReview => AppTheme.mutedTerracotta,
                          StoryStatus.rejected => Colors.red.shade700,
                        },
                      ),
                      onTap: story.id != null
                          ? () => context.push('/story/${story.id}')
                          : null,
                    ),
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
