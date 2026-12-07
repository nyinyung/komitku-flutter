import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

import 'package:flutter/foundation.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [DirectoryTable, TaskTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      final CleaningId = await into(directoryTable).insert(DirectoryTableCompanion.insert(name: 'Cleaning'));

      await batch((b) {
        b.insertAll(taskTable, [
          TaskTableCompanion.insert(title: 'Making the Bed', directoryId: CleaningId),
          TaskTableCompanion.insert(title: 'Mashing Clothes', directoryId: CleaningId),
          TaskTableCompanion.insert(title: 'Cleaning the Floor', directoryId: CleaningId),
        ]);
      });
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = on');
    },
  );
}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'komitku_db',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
      onResult: (result) {
        if (result.missingFeatures.isNotEmpty) {
          debugPrint(
                'Drift web use: ${result.chosenImplementation}, '
                'fitur not excist: ${result.missingFeatures}',
          );
        }
      },
    ),
  );
}
