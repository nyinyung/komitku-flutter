import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:ui';

import '../../../../../core/constants/app_colors.dart';
import '../../notifiers/directory_provider.dart';
import '../../notifiers/task_provider.dart';

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TOP BAR: Statis (Tidak ikut rebuild saat tugas dicentang)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.8,
                          height: 1.0,
                        ),
                        children: [
                          TextSpan(
                            text: 'Komit',
                            style: TextStyle(color: AppColors.textPrimary),
                          ),
                          TextSpan(
                            text: 'ku',
                            style: TextStyle(color: AppColors.accentGreen),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.accentGreen,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Expanded(
                          child: _DirectoryLabelText(), // Dirender terpisah agar efisien
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const _ResetButton(),
            ],
          ),

          const SizedBox(height: 24),

          // MAIN PROGRESS SECTION: Hanya bagian ini yang mendengarkan perubahan state
          const Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ProgressPercentText(),
                    SizedBox(height: 6),
                    Text(
                      'TASKS COMPLETED',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12),
              _ProgressIconWidget(),
            ],
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// ISOLATED CONSUMER WIDGETS (Mencegah Rebuild Seluruh Header)
// =========================================================================

class _DirectoryLabelText extends ConsumerWidget {
  const _DirectoryLabelText();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedId = ref.watch(selectedDirectoryProvider);
    final directories = ref.watch(directoryProvider);

    if (directories.isEmpty) {
      return const Text('NO DIRECTORY');
    }

    final selectedDirectory = directories.where((d) => d.id == selectedId);

    final label = selectedDirectory.isNotEmpty
        ? selectedDirectory.first.name.toUpperCase()
        : directories.first.name.toUpperCase();

    return Text(
      'DIRECTORY: $label',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 10,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.4,
      ),
    );
  }
}

class _ProgressPercentText extends ConsumerWidget {
  const _ProgressPercentText();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final percent = ref.watch(progressProvider);
    final progress = percent.clamp(0.0, 100.0).toDouble();

    return Text(
      '${progress.round()}%',
      style: const TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.5,
        height: 1.0,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _ProgressIconWidget extends StatelessWidget {
  const _ProgressIconWidget();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 110,
          height: 100,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.glassSurface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -5,
                bottom: -12,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  size: 75,
                  color: AppColors.textPrimary.withValues(alpha: 0.06),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'DAILY MINDSET',
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                      color: AppColors.textPrimary.withValues(alpha: 0.65),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'ONE DAY.',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                      height: 1,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    'ONE STEP.',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                      height: 1,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 7),

                  Container(
                    width: 24,
                    height: 2,
                    decoration: BoxDecoration(
                      color: AppColors.textPrimary.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResetButton extends ConsumerWidget {
  const _ResetButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedId = ref.watch(selectedDirectoryProvider);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.glassSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.glassBorder, width: 1),
      ),
      child: IconButton(
        tooltip: 'Reset tasks',
        onPressed: () {
          ref.read(taskProvider.notifier).resetAllTask(selectedId);
        },
        icon: const Icon(
          Icons.refresh_rounded,
          color: AppColors.textPrimary,
          size: 20,
        ),
      ),
    );
  }
}
