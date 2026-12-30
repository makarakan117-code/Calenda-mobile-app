import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';

class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({super.key});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Add a task'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Task title'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a task title'
                    : null,
              ),
              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 2,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              Navigator.pop(
                context,
                Task(
                  title: titleController.text.trim(),
                  description: descriptionController.text.trim(),
                ),
              );
            },
            child: const Text('Add task'),
          ),
        ],
      );
}

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> get tasks => AppData.instance.tasks;

  Future<void> addTask() async {
    final task = await showDialog<Task>(
      context: context,
      builder: (_) => const AddTaskDialog(),
    );
    if (task != null && mounted) {
      AppData.instance.addTask(task);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final completed = tasks.where((task) => task.isCompleted).toList();
    final pending = tasks.where((task) => !task.isCompleted).toList();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('My Tasks', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Add task',
            onPressed: addTask,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(18), children: [
        Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: const Color(0xFF4F6BED), borderRadius: BorderRadius.circular(18)), child: Text('${tasks.length} total tasks  •  ${completed.length} completed  •  ${pending.length} pending', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
        const SizedBox(height: 22),
        Text('Pending (${pending.length})', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (pending.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('No pending tasks. Add a task to get started.', style: TextStyle(color: Colors.grey)),
          ),
        ...pending.map((task) => TaskCard(task: task, onChanged: (value) => setState(() => AppData.instance.updateTask(task, value ?? false)))),
        const SizedBox(height: 10),
        Text('Completed (${completed.length})', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (completed.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('No completed tasks yet.', style: TextStyle(color: Colors.grey)),
          ),
        ...completed.map((task) => TaskCard(task: task, onChanged: (value) => setState(() => AppData.instance.updateTask(task, value ?? false)))),
      ]),
    );
  }
}
