import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/note_model.dart';
import '../providers/note_provider.dart';

class NoteCard extends StatelessWidget {
  final NoteModel note;

  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        title: Text(note.title),
        subtitle: Text(note.description),
        onTap: () {
          context.push("/note", extra: note);
        },
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () {
            context.read<NoteProvider>().delete(note.id);
          },
        ),
      ),
    );
  }
}
