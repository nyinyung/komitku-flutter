import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final backgroundProvider = AsyncNotifierProvider<BackgroundNotifier, String?>(
  BackgroundNotifier.new,
);

class BackgroundNotifier extends AsyncNotifier<String?> {
  static const _key = 'custom_background_path';

  @override
  Future<String?> build() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPath = prefs.getString(_key);

    if (savedPath == null) return null;

    if (!await File(savedPath).exists()) {
      await prefs.remove(_key);
      return null;
    }

    return savedPath;
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();

    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
    );

    if (picked == null) return;

    final appDirectory = await getApplicationSupportDirectory();

    final extension = p.extension(picked.name).isNotEmpty
        ? p.extension(picked.name)
        : '.jpg';

    final targetPath = p.join(appDirectory.path, 'custom_background$extension');

    final oldPath = state.asData?.value;

    final savedFile = await File(picked.path).copy(targetPath);

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_key, savedFile.path);

    state = AsyncData(savedFile.path);

    if (oldPath != null && oldPath != savedFile.path) {
      try {
        final oldFile = File(oldPath);
        if (await oldFile.exists()) {
          await oldFile.delete();
        }
      } catch (_) {
        // Abaikan kegagalan menghapus file lama.
      }
    }
  }

  Future<void> resetBackground() async {
    final oldPath = state.asData?.value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);

    state = const AsyncData(null);

    if (oldPath != null) {
      try {
        final file = File(oldPath);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {
        // Abaikan kegagalan menghapus file.
      }
    }
  }
}
