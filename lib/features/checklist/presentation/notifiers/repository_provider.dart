import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../data/repositories/app_repository.dart';
import '../../data/repositories/drift_app_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final repositoryProvider = Provider<AppRepository>((ref) {
  return DriftAppRepository(ref.watch(databaseProvider));
});