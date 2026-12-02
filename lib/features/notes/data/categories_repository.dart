import 'package:notes_app_ku/core/database/app_database.dart';

class CategoriesRepository {
  final AppDatabase _database;
  CategoriesRepository(this._database);

  Future<int> addCategory({required String name}) {
    return _database
        .into(_database.categoriesTable)
        .insert(CategoriesTableCompanion.insert(name: name));
  }
}
