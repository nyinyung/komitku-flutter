import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komitku/features/checklist/presentation/notifiers/directory_provider.dart';

import '../notifiers/task_provider.dart';
import 'widgets/directory_list.dart';
import 'widgets/progress_header.dart';
import 'widgets/quick_input.dart';
import 'widgets/draggable_task_tile.dart';

import '../notifiers/category_provider.dart';

import '../widgets/category_header.dart';
import '../widgets/category_section.dart';

class HomeScreen extends ConsumerWidget {
  // Perbaikan penamaan konstruktor dari 'const new' menjadi 'const HomeScreen'
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(taskProvider, (previous, next) {
      if (next.isNotEmpty) {
        ref
            .read(categoryProvider.notifier)
            .assignUncategorizedTasks(
              next.map((task) => task.id.toString()).toList(),
            );
      }
    });

    final categories = ref.watch(categoryProvider).categories;
    final tasks = ref.watch(filteredTaskProvider);
    final directories = ref.watch(directoryProvider);

    if (directories.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER TETAP
            const ProgressHeader(),

            // BODY SCROLLABLE
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const DirectoryList(),

                  const SizedBox(height: 16),

                  ...categories.map((category) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CategoryHeader(category: category),

                        CategoryTaskList(tasks: tasks, category: category),

                        const SizedBox(height: 16),
                      ],
                    );
                  }),

                  const CategorySection(),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            // QUICK INPUT TETAP DI BAWAH
            const QuickInput(),
          ],
        ),
      ),
    );
  }
}
