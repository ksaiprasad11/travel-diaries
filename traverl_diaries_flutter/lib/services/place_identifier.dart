import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../client.dart';

Future<void> identifyPlaceFromPhoto(BuildContext context) async {
  final picker = ImagePicker();
  final picked = await picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 80,
    maxWidth: 1280,
  );
  if (picked == null || !context.mounted) return;

  final bytes = await picked.readAsBytes();
  if (!context.mounted) return;

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: FutureBuilder<String>(
          future: client.aiAssistant.identifyPlaceFromImage(
            imageBytes: ByteData.sublistView(bytes),
            mimeType: 'image/jpeg',
          ),
          builder: (ctx, snapshot) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'On-Spot Place Identifier',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    bytes,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 14),
                if (snapshot.connectionState == ConnectionState.waiting) ...[
                  const LinearProgressIndicator(),
                  const SizedBox(height: 8),
                  const Text('Analyzing photo...'),
                ] else if (snapshot.hasError)
                  Text('Error: ${snapshot.error}')
                else
                  Text(snapshot.data ?? 'No details available.'),
                const SizedBox(height: 16),
              ],
            );
          },
        ),
      );
    },
  );
}
