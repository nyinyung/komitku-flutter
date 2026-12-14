import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/task_category.dart';
import '../notifiers/category_provider.dart';

class CategoryHeader extends ConsumerWidget {
  const CategoryHeader({super.key, required this.category});

  final TaskCategory category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DragTarget<int>(
      onWillAcceptWithDetails: (details) => true,
      onAcceptWithDetails: (details) {
        ref.read(categoryProvider.notifier).moveTask(details.data, category.id);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: isHovering
                ? Colors.blue.withValues(alpha: 0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    category.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              IconButton(
                onPressed: () => _editCategory(context, ref),
                icon: const Icon(
                  Icons.edit_outlined,
                  color: Colors.white60,
                  size: 18,
                ),
              ),

              IconButton(
                onPressed: () => _deleteCategory(context, ref),
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.white60,
                  size: 18,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _editCategory(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController(text: category.name);

    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Category'),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    controller.dispose();

    if (result != null && result.trim().isNotEmpty) {
      await ref
          .read(categoryProvider.notifier)
          .editCategory(category.id, result.trim());
    }
  }

  Future<void> _deleteCategory(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Category?'),
        content: Text(
          'Delete "${category.name}"? Tasks will return to Uncategorized.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await ref.read(categoryProvider.notifier).deleteCategory(category.id);
    }
  }
}
