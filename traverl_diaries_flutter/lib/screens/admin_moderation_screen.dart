import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';

class AdminModerationScreen extends StatefulWidget {
  const AdminModerationScreen({super.key});

  @override
  State<AdminModerationScreen> createState() => _AdminModerationScreenState();
}

class _AdminModerationScreenState extends State<AdminModerationScreen> {
  StoryStatus? _selectedStatus = StoryStatus.pendingReview;
  final _searchController = TextEditingController();
  late Future<ModerationStats> _statsFuture;
  late Future<List<ModerationQueueItem>> _queueFuture;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _reload() {
    setState(() {
      _statsFuture = client.moderation.getStats();
      _queueFuture = client.moderation.listQueue(
        status: _selectedStatus,
        search: _searchController.text,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Moderation'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _reload,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FutureBuilder<ModerationStats>(
            future: _statsFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Access denied or error: ${snapshot.error}',
                      style: const TextStyle(color: AppTheme.mutedTerracotta),
                    ),
                  ),
                );
              }
              final stats = snapshot.data;
              if (stats == null) {
                return const LinearProgressIndicator();
              }
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _StatChip('Total', stats.totalSubmissions, AppTheme.deepCharcoal),
                  _StatChip('Pending', stats.pendingCount, AppTheme.mutedTerracotta),
                  _StatChip('Approved', stats.approvedCount, AppTheme.forestGreen),
                  _StatChip('Verified', stats.sourceVerifiedCount, AppTheme.forestGreen),
                  _StatChip('Memories', stats.communityMemoryCount, AppTheme.warmGold),
                  _StatChip('Rejected', stats.rejectedCount, Colors.red.shade700),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search by title, place, or author...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  _reload();
                },
              ),
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => _reload(),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _filterChip('Pending', StoryStatus.pendingReview),
                _filterChip('All', null),
                _filterChip('Source Verified', StoryStatus.sourceVerified),
                _filterChip('Community Memory', StoryStatus.communityMemory),
                _filterChip('Rejected', StoryStatus.rejected),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FutureBuilder<List<ModerationQueueItem>>(
            future: _queueFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Text('Could not load queue: ${snapshot.error}');
              }
              final items = snapshot.data ?? const <ModerationQueueItem>[];
              if (items.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: Text('No submissions match this filter.')),
                  ),
                );
              }
              return Column(
                children: items.map((item) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(item.story.title),
                      subtitle: Text(
                        '${item.place.name} (${item.place.category}) • by ${item.author.displayName}\n'
                        'Photos: ${item.imageCount} • Audio: ${item.audioCount} • Sources: ${item.sourceCount}',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () async {
                        await context.push('/admin/review/${item.story.id}');
                        _reload();
                      },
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

  Widget _filterChip(String label, StoryStatus? status) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: _selectedStatus == status,
        onSelected: (_) {
          _selectedStatus = status;
          _reload();
        },
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip(this.label, this.count, this.color);

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text('$label: $count'),
      side: BorderSide(color: color.withValues(alpha: 0.4)),
    );
  }
}
