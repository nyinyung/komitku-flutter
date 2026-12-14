import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/directory_provider.dart';
import '../notifiers/task_provider.dart';
import '../notifiers/category_provider.dart';

import 'widgets/directory_list.dart';
import 'widgets/progress_header.dart';
import 'widgets/quick_input.dart';
import 'widgets/draggable_task_tile.dart';

import '../widgets/category_header.dart';
import '../widgets/category_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final directories = ref.watch(directoryProvider);
    final selectedId = ref.watch(selectedDirectoryProvider);

    final directoryId = selectedId ?? directories.firstOrNull?.id;

    final tasks = ref.watch(filteredTaskProvider);

    if (directoryId == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final categoriesAsync = ref.watch(categoriesProvider(directoryId));

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            const ProgressHeader(),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const DirectoryList(),

                  const SizedBox(height: 16),

                  categoriesAsync.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (error, stack) => Text(
                      'Gagal memuat kategori: $error',
                      style: const TextStyle(color: Colors.red),
                    ),
                    data: (categories) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ...categories.map((category) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CategoryHeader(category: category),

                                CategoryTaskList(
                                  tasks: tasks,
                                  categoryId: category.id,
                                ),

                                const SizedBox(height: 16),
                              ],
                            );
                          }),

                          const Text(
                            'Uncategorized',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          CategoryTaskList(tasks: tasks, categoryId: null),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  CategorySection(directoryId: directoryId),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            const QuickInput(),
          ],
        ),
      ),
    );
  }
}
