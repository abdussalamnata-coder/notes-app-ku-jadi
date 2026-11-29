import 'dart:async';

import './notes_repository_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotesController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> addNote({required String title, required String content}) async {
    state = const AsyncLoading();
    try {
      await ref
          .read(notesRepositoryProvider)
          .addNote(title: title, content: content);
      state = const AsyncData(null);
    } catch (error, stactTrace) {
      state = const AsyncError(error, stackTrace);
    }
  }
}
