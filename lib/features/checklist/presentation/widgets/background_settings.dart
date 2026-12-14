import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/notifiers/background_provider.dart';

class BackgroundSettings extends ConsumerWidget {
  const BackgroundSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final background = ref.watch(backgroundProvider);
    final notifier = ref.read(backgroundProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Appearance',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        background.when(
          data: (path) => Column(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.image_outlined,
                  color: Colors.white70,
                ),
                title: const Text(
                  'Change Background',
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  'Choose an image from gallery',
                  style: TextStyle(color: Colors.white54),
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: Colors.white54,
                ),
                onTap: () => notifier.pickImage(),
              ),

              if (path != null)
                ListTile(
                  leading: const Icon(Icons.restart_alt, color: Colors.white70),
                  title: const Text(
                    'Reset Background',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () => notifier.resetBackground(),
                ),
            ],
          ),
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) =>
              Text('Error: $error', style: const TextStyle(color: Colors.red)),
        ),
      ],
    );
  }
}
