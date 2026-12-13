import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app_ku/features/notes/data/models/note_with_category.dart';
import 'package:notes_app_ku/features/notes/logic/notes_controller.dart';

import './notes_repository_provider.dart';

final StreamProvider<List<NoteWithCategory>> notesStreamProvider =
    StreamProvider<List<NoteWithCategory>>((ref) {
      final repository = ref.watch(notesRepositoryProvider);
      return repository.watchNotesWithCategories();
    });

final notesControllerProvider = AsyncNotifierProvider<NotesController, void>(
  NotesController.new,
);
