class NoteModel {
  final String id;
  final String title;
  final String description;

  NoteModel({required this.id, required this.title, required this.description});

  /// Creates a [NoteModel] instance from a Firestore document.
  factory NoteModel.fromFirestore(Map<String, dynamic> json, String id) {
    return NoteModel(
      id: id,
      title: json["title"],
      description: json["description"],
    );
  }

  Map<String, dynamic> toMap() {
    return {"title": title, "description": description};
  }
}
