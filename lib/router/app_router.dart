import 'package:go_router/go_router.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/screens/add_edit_note_screen.dart';
import 'package:notes_app/screens/notes_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(path: "/", builder: (context, state) => const NotesScreen()),
    GoRoute(
      path: "/note",
      builder: (context, state) {
        return AddEditNoteScreen(note: state.extra as NoteModel?);
      },
    ),
  ],
);
