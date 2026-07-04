import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/providers/note_provider.dart';
import 'package:provider/provider.dart';

class AddEditNoteScreen extends StatefulWidget {
  final NoteModel? note;

  const AddEditNoteScreen({super.key, this.note});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController title;

  late TextEditingController description;

  @override
  void initState() {
    super.initState();

    title = TextEditingController(text: widget.note?.title);

    description = TextEditingController(text: widget.note?.description);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<NoteProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? "Add Note" : "Edit Note"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: title,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (v) => v!.isEmpty ? "Enter title" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: description,
                maxLines: 5,
                decoration: const InputDecoration(labelText: "Description"),
                validator: (v) => v!.isEmpty ? "Enter description" : null,
              ),
              const SizedBox(height: 30),
              FilledButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;

                  final note = NoteModel(
                    id: widget.note?.id ?? "",
                    title: title.text,
                    description: description.text,
                  );

                  if (widget.note == null) {
                    await provider.add(note);
                  } else {
                    await provider.update(note);
                  }

                  if (context.mounted) {
                    context.pop();
                  }
                },
                child: Text(widget.note == null ? "Save" : "Update"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
