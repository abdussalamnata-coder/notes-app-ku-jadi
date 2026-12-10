import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app_ku/features/categories/logic/categories_repository_provider.dart';

final categoriesProvider = FutureProvider((ref) {
  final repository = ref.watch(categoriesRepositoryProvider);

  return repository.getAllCategories();
});
