import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_app_ku/features/notes/data/models/note_with_category.dart';
// import 'package:notes_app_ku/features/notes/logic/notes_provider.dart';
// import 'package:notes_app_ku/features/notes/presentation/pages/note_form_page.dart';
import 'package:intl/intl.dart';

class NotesTile extends ConsumerWidget {
  final List<NoteWithCategory> listNotes;
  const NotesTile({super.key, required this.listNotes});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 50),
      itemCount: listNotes.length,
      itemBuilder: (context, index) {
        final noteItem = listNotes[index];

        final note = noteItem.note;
        final category = noteItem.category;

        // final int? indexCategory = note.categoryId;
        final String longText = note.content;
        final updatedAt = note.updatedAt;
        bool isUpdatedToday =
            updatedAt != null &&
            updatedAt.year == now.year &&
            updatedAt.month == now.month &&
            updatedAt.day == now.day;
        final String updatedText;
        final IconData updatedIcon;

        if (updatedAt == null) {
          updatedText = 'Unknwown';
          updatedIcon = Icons.info_outline;
        } else if (isUpdatedToday) {
          updatedText = DateFormat('HH:mm').format(updatedAt);
          updatedIcon = Icons.access_time;
        } else {
          updatedIcon = Icons.calendar_month_outlined;
          updatedText = DateFormat('d MMM').format(updatedAt);
        }

        return Container(
          margin: EdgeInsets.fromLTRB(24, 4, 24, 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadiusGeometry.circular(8),
            gradient: LinearGradient(colors: [Colors.green, Colors.grey]),
            boxShadow: [BoxShadow(color: Colors.amber)],
          ),
          child: ListTile(
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(updatedIcon), Text(updatedText)],
            ),

            // trailing: IconButton(
            //   onPressed: () {
            //     showDialog(
            //       context: context,

            //       builder: (context) {
            //         return Consumer(
            //           builder: (context, ref, child) {
            //             final controllerState = ref.watch(
            //               notesControllerProvider,
            //             );
            //             return AlertDialog(
            //               title: Text('Konfirmasi'),
            //               actions: [
            //                 TextButton(
            //                   onPressed: controllerState.isLoading
            //                       ? null
            //                       : () {
            //                           Navigator.pop(context);
            //                         },
            //                   child: Text('NO'),
            //                 ),
            //                 TextButton(
            //                   onPressed: controllerState.isLoading
            //                       ? null
            //                       : () async {
            //                           await ref
            //                               .read(
            //                                 notesControllerProvider.notifier,
            //                               )
            //                               .deleteNote(id: note.id);
            //                           if (!context.mounted) return;
            //                           if (ref
            //                               .read(notesControllerProvider)
            //                               .hasError) {
            //                             return;
            //                           }
            //                           Navigator.pop(context);
            //                         },
            //                   child: controllerState.isLoading
            //                       ? const CircularProgressIndicator()
            //                       : Text('Yes'),
            //                 ),
            //               ],
            //             );
            //           },
            //         );
            //       },
            //     );
            //   },
            //   icon: Icon(Icons.delete),
            // ),
            // onTap: () {
            //   Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //       builder: (context) => NoteFromPage(oldNote: note),
            //     ),
            //   );
            // },
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(longText, maxLines: 1, overflow: TextOverflow.ellipsis),
                SizedBox(height: 5),
                Text(category?.name ?? 'No Category'),
              ],
            ),

            title: Text(
              note.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        );
      },
    );
  }
}
