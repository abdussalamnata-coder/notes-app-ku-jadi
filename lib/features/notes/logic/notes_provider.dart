import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app_ku/core/database/app_database.dart';
import 'package:notes_app_ku/features/notes/logic/notes_controller.dart';

import './notes_repository_provider.dart';

final StreamProvider<List<NotesTableData>> notesStreamProvider =
    StreamProvider<List<NotesTableData>>((ref) {
      final repository = ref.watch(notesRepositoryProvider);
      return repository.watchAllNotes();
    });

final AsyncNotifierProvider notesControllerProvider =
    AsyncNotifierProvider<NotesController, void>(NotesController.new);
