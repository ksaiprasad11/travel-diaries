import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:record/record.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

import '../client.dart';
import '../providers/app_providers.dart';
import '../providers/map_providers.dart';
import '../theme/app_theme.dart';

class ContributeStoryScreen extends ConsumerStatefulWidget {
  const ContributeStoryScreen({super.key});

  @override
  ConsumerState<ContributeStoryScreen> createState() =>
      _ContributeStoryScreenState();
}

class _ContributeStoryScreenState extends ConsumerState<ContributeStoryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _placeNameController = TextEditingController();
  final _cityController = TextEditingController(text: 'Hyderabad');
  final _sourceTitleController = TextEditingController();
  final _sourceUrlController = TextEditingController();

  String _category = 'Heritage';
  LanguageCode _language = LanguageCode.en;
  bool _confirmedOwnership = false;
  bool _isSubmitting = false;
  String? _uploadStatus;

  final ImagePicker _picker = ImagePicker();
  final List<XFile> _selectedImages = [];

  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _previewPlayer = AudioPlayer();
  bool _isRecording = false;
  String? _recordedAudioPath;
  int _recordSeconds = 0;
  Timer? _recordTimer;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _placeNameController.dispose();
    _cityController.dispose();
    _sourceTitleController.dispose();
    _sourceUrlController.dispose();
    _recordTimer?.cancel();
    _recorder.dispose();
    _previewPlayer.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    try {
      final picked = await _picker.pickMultiImage(imageQuality: 80);
      if (picked.isNotEmpty && mounted) {
        setState(() => _selectedImages.addAll(picked));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not pick images: $e')),
        );
      }
    }
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      final path = await _recorder.stop();
      _recordTimer?.cancel();
      if (mounted) {
        setState(() {
          _isRecording = false;
          _recordedAudioPath = path;
        });
      }
      return;
    }

    final hasPermission = await _recorder.hasPermission();
    if (!hasPermission) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Microphone permission denied. Audio recording skipped.'),
          ),
        );
      }
      return;
    }

    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: 'story_audio_${DateTime.now().millisecondsSinceEpoch}.m4a',
    );
    _recordSeconds = 0;
    _recordTimer?.cancel();
    _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _recordSeconds++);
    });
    if (mounted) {
      setState(() {
        _isRecording = true;
        _recordedAudioPath = null;
      });
    }
  }

  Future<void> _submit() async {
    if (!client.auth.isAuthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please sign in on the Profile tab before submitting a story.'),
        ),
      );
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    if (!_confirmedOwnership) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please confirm content ownership and upload permission.'),
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _uploadStatus = 'Preparing submission...';
    });

    try {
      final uploadedImages = <String>[];
      for (var i = 0; i < _selectedImages.length; i++) {
        setState(() {
          _uploadStatus =
              'Uploading photo ${i + 1} of ${_selectedImages.length}...';
        });
        final bytes = await _selectedImages[i].readAsBytes();
        final path =
            'stories/images/${DateTime.now().millisecondsSinceEpoch}_$i.jpg';
        final storedPath = await client.story.uploadMedia(
          path,
          ByteData.sublistView(bytes),
        );
        uploadedImages.add(storedPath);
      }

      String? uploadedAudio;
      if (_recordedAudioPath != null) {
        setState(() => _uploadStatus = 'Uploading audio recording...');
        final audioFile = XFile(_recordedAudioPath!);
        final audioBytes = await audioFile.readAsBytes();
        final path =
            'stories/audio/${DateTime.now().millisecondsSinceEpoch}.m4a';
        uploadedAudio = await client.story.uploadMedia(
          path,
          ByteData.sublistView(audioBytes),
        );
      }

      setState(() => _uploadStatus = 'Saving story...');
      final loc = ref.read(activeLocationProvider);

      await client.story.createStorySubmission(
        title: _titleController.text,
        content: _contentController.text,
        category: _category,
        originalLanguage: _language,
        placeName: _placeNameController.text,
        placeCity: _cityController.text,
        latitude: loc.latitude,
        longitude: loc.longitude,
        imagePaths: uploadedImages,
        audioPath: uploadedAudio,
        audioDurationSeconds: uploadedAudio != null ? _recordSeconds : null,
        sourceTitle: _sourceTitleController.text.isNotEmpty
            ? _sourceTitleController.text
            : null,
        sourceUrl: _sourceUrlController.text.isNotEmpty
            ? _sourceUrlController.text
            : null,
      );

      ref.invalidate(placesProvider);
      ref.invalidate(approvedStoriesProvider);
      ref.invalidate(filteredPlacesProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Story submitted for review (PENDING_REVIEW).'),
            backgroundColor: AppTheme.forestGreen,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Submission failed: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
          _uploadStatus = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = ref.watch(activeLocationProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Contribute Story')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Story Title *',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Title is required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _contentController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Story Description *',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Description is required'
                  : null,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _category,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                    items: ['Heritage', 'Culture', 'Memory', 'Nature']
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _category = v);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<LanguageCode>(
                    initialValue: _language,
                    decoration: const InputDecoration(
                      labelText: 'Language',
                      border: OutlineInputBorder(),
                    ),
                    items: LanguageCode.values
                        .map(
                          (l) => DropdownMenuItem(
                            value: l,
                            child: Text(l.name.toUpperCase()),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _language = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _placeNameController,
              decoration: InputDecoration(
                labelText: 'Place Name *',
                helperText:
                    'Using location: ${loc.latitude.toStringAsFixed(4)}, ${loc.longitude.toStringAsFixed(4)}',
                border: const OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Place name is required'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'City',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: _isSubmitting ? null : _pickImages,
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text('Add Photos (${_selectedImages.length})'),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: _isSubmitting ? null : _toggleRecording,
                  icon: Icon(
                    _isRecording ? Icons.stop : Icons.mic_none,
                    color: _isRecording ? Colors.red : null,
                  ),
                  label: Text(
                    _isRecording
                        ? 'Stop (${_recordSeconds}s)'
                        : (_recordedAudioPath != null
                            ? 'Recorded (${_recordSeconds}s)'
                            : 'Record Audio'),
                  ),
                ),
              ],
            ),
            if (_selectedImages.isNotEmpty) ...[
              const SizedBox(height: 10),
              SizedBox(
                height: 76,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _selectedImages.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    return Chip(
                      label: Text('Photo ${index + 1}'),
                      onDeleted: () =>
                          setState(() => _selectedImages.removeAt(index)),
                    );
                  },
                ),
              ),
            ],
            const SizedBox(height: 12),
            TextFormField(
              controller: _sourceTitleController,
              decoration: const InputDecoration(
                labelText: 'Source / Reference Title (Optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _sourceUrlController,
              decoration: const InputDecoration(
                labelText: 'Source URL (Optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              value: _confirmedOwnership,
              onChanged: (v) =>
                  setState(() => _confirmedOwnership = v ?? false),
              title: const Text(
                'I confirm I own this content or have permission to upload it.',
              ),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            if (_uploadStatus != null) ...[
              const SizedBox(height: 8),
              LinearProgressIndicator(),
              const SizedBox(height: 6),
              Text(_uploadStatus!),
            ],
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _isSubmitting ? null : _submit,
              child: Text(_isSubmitting ? 'Submitting...' : 'Submit Story'),
            ),
          ],
        ),
      ),
    );
  }
}
