import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../notifiers/directory_provider.dart';
import '../../notifiers/category_provider.dart';
import '../../notifiers/task_provider.dart';

class QuickInput extends ConsumerStatefulWidget {
  const QuickInput({super.key});

  @override
  ConsumerState<QuickInput> createState() => _QuickInputState();
}

class _QuickInputState extends ConsumerState<QuickInput> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final directories = ref.read(directoryProvider);
    if (directories.isEmpty) return;

    final selected = ref.read(selectedDirectoryProvider);
    final target = selected ?? directories.first.id;

    ref.read(taskProvider.notifier).addTask(text, target);

    _controller.clear();
    _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.glassSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.glassBorder, width: 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13.5,
                ),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                decoration: const InputDecoration(
                  hintText: 'Add a quick task...',
                  hintStyle: TextStyle(color: AppColors.textMuted),
                  border: InputBorder.none,
                ),
              ),
            ),
            IconButton(
              onPressed: _submit,
              icon: const Icon(
                Icons.arrow_upward_rounded,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
