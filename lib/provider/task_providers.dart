import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);

  void addTask(String title, String description) {
    final task = Task(
      id: DateTime.now().toString(),
      title: title,
      description: description,
    );
    _tasks.add(task);
    notifyListeners();
  }

  void toggleTaskCompletion(String id) {
    final idx = _tasks.indexWhere((t) => t.id == id);
    if (idx == -1) return;
    _tasks[idx].toggleCompleted();
    notifyListeners();
  }

  void updateTask(String id, String newTitle, String newDescription) {
    final idx = _tasks.indexWhere((t) => t.id == id);
    if (idx == -1) return;
    _tasks[idx].title = newTitle;
    _tasks[idx].description = newDescription;
    notifyListeners();
  }

  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
