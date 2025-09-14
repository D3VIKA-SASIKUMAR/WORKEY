import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:works/provider/task_providers.dart';
import 'package:works/widgets/task_tile.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);
    final tasks = provider.tasks;

    return Scaffold(
      backgroundColor: Colors.amberAccent,
      appBar: AppBar(
        title: Text(
          'My Tasks',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.sp),
        ),
        backgroundColor: Colors.greenAccent,
      ),
      body: tasks.isEmpty
          ? Center(
              child: Text('No tasks yet', style: TextStyle(fontSize: 18.sp)),
            )
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return TaskTile(
                  title: task.title,
                  description: task.description,
                  completed: task.completed,
                  onToggle: (value) => provider.toggleTaskCompletion(task.id),
                  onDelete: () => provider.removeTask(task.id),
                  onEdit: () => showEditDialog(
                    context,
                    task.id,
                    task.title,
                    task.description,
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent,
        onPressed: () => showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}

void showAddDialog(BuildContext context) {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final provider = Provider.of<TaskProvider>(context, listen: false);

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.greenAccent,
        title: const Text('Add Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(hintText: 'Title'),
            ),
            SizedBox(height: 8.h),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(hintText: 'Description'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () {
              final title = titleController.text.trim();
              final description = descriptionController.text.trim();

              if (title.isEmpty || description.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Title and Description cannot be empty'),
                  ),
                );
                return;
              }

              provider.addTask(title, description);
              Navigator.of(context).pop();
            },
            child: const Text('Add', style: TextStyle(color: Colors.black)),
          ),
        ],
      );
    },
  );
}

void showEditDialog(
  BuildContext context,
  String id,
  String currentTitle,
  String currentDescription,
) {
  final titleController = TextEditingController(text: currentTitle);
  final descriptionController = TextEditingController(text: currentDescription);
  final provider = Provider.of<TaskProvider>(context, listen: false);

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.amber,
        title: const Text('Edit Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(hintText: 'Title'),
            ),
            SizedBox(height: 8.h),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(hintText: 'Description'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () {
              final title = titleController.text.trim();
              final description = descriptionController.text.trim();

              if (title.isEmpty || description.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Title and Description cannot be empty'),
                  ),
                );
                return;
              }

              provider.updateTask(id, title, description);
              Navigator.of(context).pop();
            },
            child: const Text('Save', style: TextStyle(color: Colors.black)),
          ),
        ],
      );
    },
  );
}
