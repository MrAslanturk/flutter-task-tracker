import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:uuid/uuid.dart';

import '../../data/task_local_storage.dart';
import '../../domain/task.dart';
import '../../domain/task_filter.dart';
import '../../domain/task_stats.dart';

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

final searchQueryProvider = StateProvider<String>((ref) {
  // Başlangıçta arama boş.
  return '';
});

final searchedTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(filteredTasksProvider);
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();

  if (query.isEmpty) {
    return tasks;
  }

  // Başlık içinde aranan kelime geçiyorsa göster.
  return tasks.where((task) {
    return task.title.toLowerCase().contains(query);
  }).toList();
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
  TasksNotifier() : super(TaskLocalStorage.loadTasks());

  final _uuid = const Uuid();

  // State her değiştiğinde listeyi local storage'a kaydediyoruz.
  Future<void> _save() async {
    await TaskLocalStorage.saveTasks(state);
  }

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
    _save();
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

    _save();
  }

  // Görevi listeden kaldırıyoruz.
  void deleteTask(String id) {
    state = state.where((task) => task.id != id).toList();
    _save();
  }

  // Silinen görevi geri almak için kullanıyoruz.
  // Undo işleminde task'ı tekrar listenin başına ekliyoruz.
  void restoreTask(Task task) {
    state = [task, ...state];
    _save();
  }
 
}
