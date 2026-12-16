import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'task_model.dart';

class TaskProvider extends ChangeNotifier {
  static const String boxName = 'tasks_box';
  final List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => List.unmodifiable(_tasks);

  Future<void> initAndLoad() async {
    await Hive.initFlutter();
    final box = await Hive.openBox(boxName);
    _tasks.clear();
    for (final key in box.keys) {
      final raw = box.get(key);
      if (raw is Map) {
        _tasks.add(TaskModel.fromMap(raw));
      }
    }
    notifyListeners();
  }

  Future<void> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final box = Hive.box(boxName);
    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: trimmed,
      isDone: false,
    );
    await box.put(newTask.id, newTask.toMap());
    _tasks.add(newTask);
    notifyListeners();
  }

  Future<void> toggleTask(String id) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final box = Hive.box(boxName);
    final current = _tasks[index];
    current.isDone = !current.isDone;
    await box.put(current.id, current.toMap());
    notifyListeners();
  }

  Future<void> updateTaskTitle(String id, String newTitle) async {
    final trimmed = newTitle.trim();
    if (trimmed.isEmpty) return;

    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final box = Hive.box(boxName);
    final current = _tasks[index];
    current.title = trimmed;
    await box.put(current.id, current.toMap());
    notifyListeners();
  }

  Future<void> deleteTask(String id) async {
    final box = Hive.box(boxName);
    await box.delete(id);
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}