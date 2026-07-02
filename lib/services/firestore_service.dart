import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:notes_app/models/note_model.dart';

class FirestoreService {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  final String collection = "notes";

  Stream<List<NoteModel>> getNotes() {
    return _firebaseFirestore.collection(collection).snapshots().map((
      snapshot,
    ) {
      return snapshot.docs.map((doc) {
        return NoteModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<void> addNote(NoteModel note) async {
    await _firebaseFirestore.collection(collection).add(note.toMap());
  }

  Future<void> updateNote(NoteModel note) async {
    await _firebaseFirestore
        .collection(collection)
        .doc(note.id)
        .update(note.toMap());
  }

  Future<void> deleteNote(String id) async {
    await _firebaseFirestore.collection(collection).doc(id).delete();
  }
}
