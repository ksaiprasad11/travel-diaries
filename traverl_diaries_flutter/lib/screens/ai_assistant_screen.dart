import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class AiAssistantScreen extends ConsumerStatefulWidget {
  const AiAssistantScreen({super.key, required this.storyId});

  final int storyId;

  @override
  ConsumerState<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends ConsumerState<AiAssistantScreen> {
  final _questionController = TextEditingController();
  AiAssistantResponse? _response;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    Future.microtask(_summarize);
  }

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  Future<void> _summarize() async {
    final lang = ref.read(selectedLanguageProvider);
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await client.aiAssistant.summarizeStory(
        storyId: widget.storyId,
        language: lang,
      );
      if (mounted) setState(() => _response = res);
    } catch (e) {
      if (mounted) setState(() => _error = 'Could not summarize: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _ask() async {
    final q = _questionController.text.trim();
    if (q.isEmpty) return;
    final lang = ref.read(selectedLanguageProvider);
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await client.aiAssistant.askAboutStory(
        storyId: widget.storyId,
        question: q,
        language: lang,
      );
      if (mounted) {
        setState(() {
          _response = res;
          _questionController.clear();
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = 'Could not answer: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final res = _response;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Story Assistant'),
        actions: [
          IconButton(
            icon: const Icon(Icons.summarize_outlined),
            tooltip: 'Summarize Story',
            onPressed: _loading ? null : _summarize,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_loading) const LinearProgressIndicator(),
                if (_error != null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        _error!,
                        style: const TextStyle(color: AppTheme.mutedTerracotta),
                      ),
                    ),
                  ),
                if (res != null) ...[
                  if (res.notice != null)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.warmGold.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        res.notice!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  Chip(
                    label: Text(
                      res.verificationStatus == StoryStatus.sourceVerified
                          ? 'Grounded in Source-Verified History'
                          : 'Based on Community Memory',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        res.answerText,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  ),
                  if (res.evidenceReferences.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      'Evidence References',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ...res.evidenceReferences.map(
                      (s) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(
                          Icons.verified_outlined,
                          color: AppTheme.forestGreen,
                        ),
                        title: Text(s.title),
                        subtitle: Text(s.citation ?? s.url ?? ''),
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _questionController,
                      maxLength: 500,
                      decoration: const InputDecoration(
                        hintText: 'Ask about this place or story...',
                        counterText: '',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => _ask(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _loading ? null : _ask,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
