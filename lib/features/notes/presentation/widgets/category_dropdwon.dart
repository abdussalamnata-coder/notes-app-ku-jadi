import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_app_ku/features/categories/data/categories_provider.dart';

class CategoryDropdwon extends ConsumerWidget {
  final int? selectedCategory;
  final ValueChanged<int?> onChanged;

  const new({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryAsync = ref.watch(categoriesProvider);

    return categoryAsync.when(
      data: (categories) {
        return DropdownButtonFormField<int>(
          initialValue: selectedCategory,
          decoration: const InputDecoration(labelText: 'category'),

          items: categories.map((category) {
            return DropdownMenuItem<int>(
              value: category.id,
              child: Text(category.name),
            );
          }).toList(),
          onChanged: (value) {
            onChanged(value);
          },
        );
      },
      error: (error, stackTrace) {
        return Text('error di $e');
      },
      loading: () => LinearProgressIndicator(),
    );
  }
}
