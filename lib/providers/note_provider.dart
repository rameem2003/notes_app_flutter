import 'package:flutter/material.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/services/firestore_service.dart';

class NoteProvider extends ChangeNotifier {
  final FirestoreService _service = FirestoreService();

  Stream<List<NoteModel>> get notes => _service.getNotes();

  Future<void> add(NoteModel note) async {
    await _service.addNote(note);
  }

  Future<void> update(NoteModel note) async {
    await _service.updateNote(note);
  }

  Future<void> delete(String id) async {
    await _service.deleteNote(id);
  }
}
