import 'package:flutter_riverpod/legacy.dart';
import 'package:uuid/uuid.dart';

import '../../domain/task.dart';

final tasksProvider = StateNotifierProvider<TasksNotifier, List<Task>>((ref) {
  return TasksNotifier();
});

class TasksNotifier extends StateNotifier<List<Task>> {
  TasksNotifier() : super([]);

  final _uuid = const Uuid();

  // Yeni görev ekleme işlemini UI içinde değil, burada yönetiyoruz.
  void addTask(String title) {
    final cleanTitle = title.trim();

    if (cleanTitle.isEmpty) return;

    final task = Task(
      id: _uuid.v4(),
      title: cleanTitle,
      createdAt: DateTime.now(),
    );

    state = [task, ...state];
  }

  // Görevin tamamlandı / tamamlanmadı durumunu değiştiriyoruz.
  void toggleTask(String id) {
    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(isCompleted: !task.isCompleted)
        else
          task,
    ];
  }

  // Görevi listeden kaldırıyoruz.
  void deleteTask(String id) {
    state = state.where((task) => task.id != id).toList();
  }
}
