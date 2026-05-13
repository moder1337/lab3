enum Priority { high, medium, low }

enum Category { work, personal, study }

class Task {
  final String id;
  final String title;
  final String description;
  bool isCompleted;
  final DateTime createdAt;
  final Category category;
  final Priority priority;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
    required this.createdAt,
    required this.category,
    required this.priority,
  });
}
