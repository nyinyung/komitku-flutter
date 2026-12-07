import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/task_directory.dart';
import '../../data/repositories/app_repository.dart';
import 'repository_provider.dart';

class DirectoryNotifier extends Notifier<List<TaskDirectory>> {
  AppRepository get _repo => ref.read(repositoryProvider);

  @override
  List<TaskDirectory> build() {
    final sub = _repo.watchDirectories().listen((list) {
      state = list;
    });
    ref.onDispose(sub.cancel);
    return [];
  }

  void addDirectory(String name) {
    _repo.addDirectory(name);
  }

  void deleteDirectory(int id) {
    _repo.deleteDirectory(id);
  }
}

final directoryProvider =
    NotifierProvider<DirectoryNotifier, List<TaskDirectory>>(
      DirectoryNotifier.new,
    );

class SelectedDirectoryNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void select(int? id) {
    state = id;
  }
}

final selectedDirectoryProvider =
    NotifierProvider<SelectedDirectoryNotifier, int?>(
      SelectedDirectoryNotifier.new,
    );
