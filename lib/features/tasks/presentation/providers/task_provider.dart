import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_task_tracker/features/tasks/domain/task_stats.dart';
import 'package:uuid/uuid.dart';

import '../../domain/task.dart';
import '../../domain/task_filter.dart';

final tasksProvider = StateNotifierProvider<TasksNotifier, List<Task>>((ref) {
  return TasksNotifier();
});

final taskFilterProvider = StateProvider<TaskFilter>((ref) {
  // Başlangıçta tüm görevleri gösteriyoruz.
  return TaskFilter.all;
});

final filteredTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(tasksProvider);
  final filter = ref.watch(taskFilterProvider);

  // Ham task listesini seçili filtreye göre dönüştürüyoruz.
  switch (filter) {
    case TaskFilter.all:
      return tasks;

    case TaskFilter.active:
      return tasks.where((task) => !task.isCompleted).toList();

    case TaskFilter.completed:
      return tasks.where((task) => task.isCompleted).toList();
  }
});

final taskStatsProvider = Provider<TaskStats>((ref) {
  final tasks = ref.watch(tasksProvider);

  final completed = tasks.where((task) => task.isCompleted).length;
  final active = tasks.length - completed;

  // Bu provider sadece istatistik üretir.
  // Asıl task datası tasksProvider içinde tutulur.
  return TaskStats(total: tasks.length, active: active, completed: completed);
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
