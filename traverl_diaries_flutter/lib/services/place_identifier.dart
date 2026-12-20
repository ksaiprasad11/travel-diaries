import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';

import '../client.dart';
import '../providers/map_providers.dart';

Future<void> identifyPlaceFromPhoto(BuildContext context, WidgetRef ref) async {
  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera),
            title: const Text('Take Photo (Camera)'),
            onTap: () => Navigator.pop(ctx, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Choose from Gallery'),
            onTap: () => Navigator.pop(ctx, ImageSource.gallery),
          ),
        ],
      ),
    ),
  );
  if (source == null || !context.mounted) return;

  final picker = ImagePicker();
  final picked = await picker.pickImage(
    source: source,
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
            String? name;
            double? lat;
            double? lng;
            String summary = snapshot.data ?? '';

            if (snapshot.hasData) {
              try {
                final cleaned = snapshot.data!
                    .replaceAll('```json', '')
                    .replaceAll('```', '')
                    .trim();
                final parsed = jsonDecode(cleaned) as Map<String, dynamic>;
                name = parsed['name'] as String?;
                lat = (parsed['latitude'] as num?)?.toDouble();
                lng = (parsed['longitude'] as num?)?.toDouble();
                summary = (parsed['summary'] as String?) ?? summary;
              } catch (_) {}
            }

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name ?? 'On-Spot Place Identifier',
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
                  const Text('Identifying structure...'),
                ] else if (snapshot.hasError)
                  Text('Error: ${snapshot.error}')
                else ...[
                  Text(summary),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        if (lat != null && lng != null) {
                          ref.read(simulatedLocationProvider.notifier).state =
                              LatLng(lat, lng);
                        }
                        Navigator.pop(ctx);
                        context.go('/map');
                      },
                      icon: const Icon(Icons.map_outlined),
                      label: const Text('Open on Map & View Stories'),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
              ],
            );
          },
        ),
      );
    },
  );
}
