class Task {
  final int? id;
  final String title;
  final bool isCompleted;

  const Task({this.id, required this.title, this.isCompleted = false});

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as int,
      title: map['title'] as String,
      isCompleted: map['is_completed'] == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'is_completed': isCompleted ? 1 : 0};
  }
}
