import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_app_ku/core/database/app_database.dart';
import 'package:notes_app_ku/features/notes/logic/notes_provider.dart';
import 'package:notes_app_ku/features/notes/presentation/pages/note_form_page.dart';

class NotesTile extends ConsumerWidget {
  final List<NotesTableData> listNotes;
  const NotesTile({super.key, required this.listNotes});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      itemCount: listNotes.length,

      itemBuilder: (context, index) {
        final String longText = listNotes[index].content;

        return Container(
          margin: EdgeInsets.fromLTRB(24, 4, 24, 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadiusGeometry.circular(8),
            gradient: LinearGradient(colors: [Colors.green, Colors.grey]),
            boxShadow: [BoxShadow(color: Colors.amber)],
          ),
          child: ListTile(
            trailing: IconButton(
              onPressed: () {
                showDialog(
                  context: context,

                  builder: (context) {
                    return Consumer(
                      builder: (context, ref, child) {
                        final controllerState = ref.watch(
                          notesControllerProvider,
                        );
                        return AlertDialog(
                          title: Text('Konfirmasi'),
                          actions: [
                            TextButton(
                              onPressed: controllerState.isLoading
                                  ? null
                                  : () {
                                      Navigator.pop(context);
                                    },
                              child: Text('NO'),
                            ),
                            TextButton(
                              onPressed: controllerState.isLoading
                                  ? null
                                  : () async {
                                      await ref
                                          .read(
                                            notesControllerProvider.notifier,
                                          )
                                          .deleteNote(id: listNotes[index].id);
                                      if (!context.mounted) return;
                                      if (ref
                                          .read(notesControllerProvider)
                                          .hasError) {
                                        return;
                                      }
                                      Navigator.pop(context);
                                    },
                              child: controllerState.isLoading
                                  ? const CircularProgressIndicator()
                                  : Text('Yes'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
              icon: Icon(Icons.delete),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NoteFromPage(oldNote: listNotes[index]),
                ),
              );
            },

            subtitle: longText.length > 30
                ? Text('${longText.substring(0, 30)}.....')
                : Text(longText),

            title: Text(listNotes[index].title),
          ),
        );
      },
    );
  }
}
