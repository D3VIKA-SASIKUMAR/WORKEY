import 'package:flutter_test/flutter_test.dart';
import 'package:works/provider/task_providers.dart';

void main() {
  group('TaskProvider Unit Tests', () {
    late TaskProvider provider;

    setUp(() {
      provider = TaskProvider();
    });

    test('Add Task increases task list', () {
      provider.addTask('Test Task', 'Description');
      expect(provider.tasks.length, 1);
      expect(provider.tasks.first.title, 'Test Task');
    });

    test('Toggle completion works', () {
      provider.addTask('Task 1', 'Desc');
      final taskId = provider.tasks.first.id;
      provider.toggleTaskCompletion(taskId);
      expect(provider.tasks.first.completed, true);
    });

    test('Update Task changes title and description', () {
      provider.addTask('Old', 'Old Desc');
      final taskId = provider.tasks.first.id;
      provider.updateTask(taskId, 'New', 'New Desc');
      expect(provider.tasks.first.title, 'New');
      expect(provider.tasks.first.description, 'New Desc');
    });

    test('Remove Task decreases list', () {
      provider.addTask('To Remove', 'Desc');
      final taskId = provider.tasks.first.id;
      provider.removeTask(taskId);
      expect(provider.tasks.length, 0);
    });
  });
}
