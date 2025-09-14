class Task {
  final String id;
  String title;
  String description;
  bool completed;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.completed = false,
  });

  void toggleCompleted() {
    completed = !completed;
  }
}
