import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/notifiers/background_provider.dart';

class AppBackground extends ConsumerWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final background = ref.watch(backgroundProvider);

    return Stack(
      fit: StackFit.expand,
      children: [
        background.when(
          data: (path) {
            if (path != null) {
              return Image.file(
                File(path),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) {
                  return Image.asset('assets/images/bg.jpg', fit: BoxFit.cover);
                },
              );
            }

            return Image.asset('assets/images/bg.jpg', fit: BoxFit.cover);
          },
          loading: () => Image.asset('assets/images/bg.jpg', fit: BoxFit.cover),
          error: (_, _) =>
              Image.asset('assets/images/bg.jpg', fit: BoxFit.cover),
        ),

        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.mistySlateTop.withValues(alpha: 0.35),
                AppColors.mossyRockMid.withValues(alpha: 0.60),
                AppColors.deepForestBottom.withValues(alpha: 1.00),
              ],
            ),
          ),
        ),

        child,
      ],
    );
  }
}
