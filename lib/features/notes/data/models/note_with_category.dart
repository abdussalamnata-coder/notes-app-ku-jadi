import 'package:notes_app_ku/core/database/app_database.dart';

class NoteWithCategory {
  final NotesTableData note;
  final CategoriesTableData? category;

  NoteWithCategory({required this.note, required this.category});
}
