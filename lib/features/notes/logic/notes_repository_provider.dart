import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/notes_repository.dart';

import 'package:notes_app_ku/core/database/dabase_provider.dart';

final Provider<NotesRepository> notesRepositoryProvider =
    Provider<NotesRepository>((ref) {
      final database = ref.watch(databaseProvider);
      return NotesRepository(database);
    }); //
