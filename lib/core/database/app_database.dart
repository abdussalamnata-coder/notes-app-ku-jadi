import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import './tables/notes_table.dart';
import './tables/categories_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [NotesTable, CategoriesTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'catatan_kita'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          await m.createTable(categoriesTable);
        }
      },
    );
  }
}
