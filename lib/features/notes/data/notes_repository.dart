import 'package:drift/drift.dart';
import 'package:notes_app_ku/core/database/app_database.dart';
import 'package:notes_app_ku/features/notes/data/models/note_with_category.dart';

class NotesRepository {
  final AppDatabase _database;
  NotesRepository(this._database);

  Stream<List<NotesTableData>> watchAllNotes() {
    return _database.select(_database.notesTable).watch();
  }

  Future<int> addNote({
    required String title,
    required String content,
    required int? categoryId,
  }) {
    final now = DateTime.now();
    return _database
        .into(_database.notesTable)
        .insert(
          NotesTableCompanion.insert(
            title: title,
            content: content,
            categoryId: Value(categoryId),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
  }

  Stream<List<NoteWithCategory>> watchNotesWithCategories() {
    final query = _database.select(_database.notesTable).join([
      leftOuterJoin(
        _database.categoriesTable,
        _database.categoriesTable.id.equalsExp(_database.notesTable.categoryId),
      ),
    ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        final note = row.readTable(_database.notesTable);
        final category = row.readTableOrNull(_database.categoriesTable);
        return NoteWithCategory(note: note, category: category);
      }).toList();
    });
  }

  Future<int> updateNote({
    required int id,
    required String title,
    required String content,
    required int? categoryId,
  }) {
    final now = DateTime.now();
    return (_database.update(
      _database.notesTable,
    )..where((tbl) => tbl.id.equals(id))).write(
      NotesTableCompanion(
        categoryId: Value(categoryId),
        title: Value(title),
        content: Value(content),
        updatedAt: Value(now),
      ),
    );
  }

  Future<int> deleteNote({required int id}) {
    return (_database.delete(
      _database.notesTable,
    )..where((tbl) => tbl.id.equals(id))).go();
  }
}
