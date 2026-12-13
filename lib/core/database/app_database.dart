import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import './tables/notes_table.dart';
import './tables/categories_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [NotesTable, CategoriesTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'catatan_kita'));

  Future<void> _seedCategories() async {
    await into(categoriesTable)
        .insert(CategoriesTableCompanion.insert(name: 'Programming'));

    await into(categoriesTable)
        .insert(CategoriesTableCompanion.insert(name: 'Personal'));

    await into(categoriesTable)
        .insert(CategoriesTableCompanion.insert(name: 'English'));
  }

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
        await _seedCategories();
      },
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON');
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          await m.createTable(categoriesTable);
        }

        if (from < 3) {
          await m.addColumn(notesTable, notesTable.categoryId);
        }
        if (from < 4) {
          await _seedCategories();
        }
        if (from < 5) {
          await m.addColumn(notesTable, notesTable.createdAt);
          await m.addColumn(notesTable, notesTable.updatedAt);
        }
      },
    );
  }
}
