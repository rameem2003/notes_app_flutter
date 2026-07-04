import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_app/providers/note_provider.dart';
import 'package:notes_app/widgets/note_card.dart';
import 'package:provider/provider.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<NoteProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push("/note");
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: provider.notes,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final notes = snapshot.data!;

          if (notes.isEmpty) {
            return const Center(child: Text("No Notes"));
          }

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (_, index) {
              return NoteCard(note: notes[index]);
            },
          );
        },
      ),
    );
  }
}
