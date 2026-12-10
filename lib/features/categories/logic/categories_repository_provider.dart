import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app_ku/core/database/dabase_provider.dart';
import 'package:notes_app_ku/features/categories/data/categories_repository.dart';

final categoriesRepositoryProvider = Provider((ref) {
  final database = ref.watch(databaseProvider);

  return CategoriesRepository(database);
});
