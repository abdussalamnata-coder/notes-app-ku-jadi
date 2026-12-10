import 'dart:async';

import './notes_repository_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotesController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> addNote({
    required String title,
    required String content,
    required int? categoryId,
  }) async {
    state = const AsyncLoading();
    try {
      await ref
          .read(notesRepositoryProvider)
          .addNote(categoryId: categoryId, title: title, content: content);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> updateNote({
    required int id,
    required String title,
    required String content,
    required int? categoryId,
  }) async {
    state = const AsyncLoading();
    try {
      await ref
          .read(notesRepositoryProvider)
          .updateNote(
            categoryId: categoryId,
            id: id,
            title: title,
            content: content,
          );
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> deleteNote({required int id}) async {
    state = const AsyncLoading();
    try {
      await ref.read(notesRepositoryProvider).deleteNote(id: id);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
