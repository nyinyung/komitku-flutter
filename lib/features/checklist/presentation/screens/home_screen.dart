import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komitku/features/checklist/presentation/notifiers/directory_provider.dart';

import '../notifiers/task_provider.dart';
import 'widgets/directory_list.dart';
import 'widgets/progress_header.dart';
import 'widgets/quick_input.dart';
import 'widgets/task_tile.dart';

class HomeScreen extends ConsumerWidget {
  // Perbaikan penamaan konstruktor dari 'const new' menjadi 'const HomeScreen'
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(filteredTaskProvider);
    final directories = ref.watch(directoryProvider);

    if (directories.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.transparent, // Menyesuaikan dengan latar belakang AppBackground
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Mencegah error overflow saat viewport terlalu kecil
            if (constraints.maxHeight < 150 || constraints.maxWidth < 100) {
              return const SizedBox.shrink();
            }

            return Column(
              children: [
                // Menggunakan const agar widget header statis tidak ikut rebuild
                const ProgressHeader(),
                const DirectoryList(),
                const SizedBox(height: 8),
                Expanded(
                  child: tasks.isEmpty
                      ? const Center(
                          child: Text(
                            'No tasks yet',
                            style: TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        )
                      : ListView.builder(
                          itemCount: tasks.length,
                          itemBuilder: (context, index) =>
                              TaskTile(task: tasks[index]),
                        ),
                ),
                const QuickInput(),
              ],
            );
          },
        ),
      ),
    );
  }
}