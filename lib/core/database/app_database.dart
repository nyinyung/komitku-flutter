import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

import 'package:flutter/foundation.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [DirectoryTable, CategoryTable, TaskTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      final cleaningId = await into(directoryTable)
          .insert(DirectoryTableCompanion.insert(name: 'Cleaning'));

      await batch((b) {
        b.insertAll(taskTable, [
          TaskTableCompanion.insert(
            title: 'Making the Bed',
            directoryId: cleaningId,
          ),
          TaskTableCompanion.insert(
            title: 'Mashing Clothes',
            directoryId: cleaningId,
          ),
          TaskTableCompanion.insert(
            title: 'Cleaning the Floor',
            directoryId: cleaningId,
          ),
        ]);
      });
    },

    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(categoryTable);
        await m.addColumn(taskTable, taskTable.categoryId);
      }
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
