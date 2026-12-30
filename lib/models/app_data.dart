import 'package:flutter/foundation.dart';

import 'event.dart';
import 'task.dart';

class AppData extends ChangeNotifier {
  AppData._();

  static final AppData instance = AppData._();

  final List<Event> events = [];
  final List<Task> tasks = [];
  final List<String> categories = ['Work', 'Study', 'Health'];

  void addEvent(Event event) {
    events.add(event);
    notifyListeners();
  }

  void addTask(Task task) {
    tasks.add(task);
    notifyListeners();
  }

  void updateTask(Task task, bool isCompleted) {
    task.isCompleted = isCompleted;
    notifyListeners();
  }

  String? addCategory(String name) {
    final cleanedName = name.trim();
    if (cleanedName.isEmpty) return null;

    final existing = categories.where(
      (category) => category.toLowerCase() == cleanedName.toLowerCase(),
    );
    if (existing.isNotEmpty) return existing.first;

    categories.add(cleanedName);
    notifyListeners();
    return cleanedName;
  }
}
