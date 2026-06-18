import 'package:flutter_task_tracker/features/tasks/domain/task.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TaskLocalStorage {
  static const boxName = 'tasks_box';

  static Future<void> init() async {
    // Önce Hive engine initialize edilmeli.
    await Hive.initFlutter();

    // Sonra box açılır.
    await Hive.openBox(boxName);
  }

  static Box get box => Hive.box(boxName);

  static List<Task> loadTasks() {
    final rawList = box.get('tasks', defaultValue: []);

    return (rawList as List)
        .map((item) => Task.fromMap(Map<String, dynamic>.from(item)))
        .toList();
  }

  static Future<void> saveTasks(List<Task> tasks) async {
    final mapped = tasks.map((task) => task.toMap()).toList();
    await box.put('tasks', mapped);
  }

  static String? loadThemeMode() {
    return box.get('theme_mode');
  }

  static Future<void> saveThemeMode(String value) async {
    await box.put('theme_mode', value);
  }
}
