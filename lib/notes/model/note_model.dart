class Note {
  final String id;
  final String title;
  final bool isDone;
  final DateTime? createdAt;

  const Note({
    required this.id,
    required this.title,
    required this.isDone,
    this.createdAt,
  });

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as String,
      title: map['title'] as String? ?? '',
      isDone: map['is_done'] as bool? ?? false,
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
    );
  }

  Note copyWith({String? title, bool? isDone}) {
    return Note(
      id: id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      createdAt: createdAt,
    );
  }
}
