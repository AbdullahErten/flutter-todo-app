class Todo {
  String id;
  String title;
  bool isCompleted;

  Todo({required this.id, required this.title, this.isCompleted = false});

  // --- DÜZELTME BURADA: Metotlar Class'ın İÇİNE alındı ---

  // 1. Serialization (Nesne -> Map)
  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'isCompleted': isCompleted};
  }

  // 2. Deserialization (Map -> Nesne)
  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      title: map['title'],
      isCompleted: map['isCompleted'],
    );
  }
} // Class burada bitiyor!
