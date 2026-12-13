import 'package:notes_app_ku/core/database/app_database.dart';

class CategoriesRepository {
  final AppDatabase _database;
  CategoriesRepository(this._database);

  Future<List<CategoriesTableData>> getAllCategories() {
    return _database.select(_database.categoriesTable).get();
  }
}
