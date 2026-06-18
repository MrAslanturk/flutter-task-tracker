import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_task_tracker/features/tasks/domain/task_filter.dart';
import 'package:flutter_task_tracker/features/tasks/presentation/providers/task_provider.dart';
import 'package:flutter_task_tracker/features/tasks/presentation/widgets/task_stats_card.dart';

class TasksPage extends ConsumerStatefulWidget {
  const TasksPage({super.key});

  @override
  ConsumerState<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends ConsumerState<TasksPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addTask() {
    ref.read(tasksProvider.notifier).addTask(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(filteredTasksProvider);
    final selectedFilter = ref.watch(taskFilterProvider);
    final stats = ref.watch(taskStatsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Task Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TaskStatsCard(stats: stats),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              onSubmitted: (_) => _addTask(),
              decoration: InputDecoration(
                hintText: 'Yeni görev ekle',
                suffixIcon: IconButton(
                  onPressed: _addTask,
                  icon: const Icon(Icons.add),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 16),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: const Text('Tümü'),
                    selected: selectedFilter == TaskFilter.all,
                    onSelected: (_) {
                      ref.read(taskFilterProvider.notifier).state =
                          TaskFilter.all;
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Aktif'),
                    selected: selectedFilter == TaskFilter.active,
                    onSelected: (_) {
                      ref.read(taskFilterProvider.notifier).state =
                          TaskFilter.active;
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Tamamlanan'),
                    selected: selectedFilter == TaskFilter.completed,
                    onSelected: (_) {
                      ref.read(taskFilterProvider.notifier).state =
                          TaskFilter.completed;
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            Expanded(
              child: tasks.isEmpty
                  ? const Center(child: Text('Henüz görev eklenmedi.'))
                  : ListView.separated(
                      itemCount: tasks.length,
                      separatorBuilder: (_, _) {
                        return const SizedBox(height: 8);
                      },
                      itemBuilder: (context, index) {
                        final task = tasks[index];

                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: task.isCompleted,
                              onChanged: (_) {
                                ref
                                    .read(tasksProvider.notifier)
                                    .toggleTask(task.id);
                              },
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                decoration: task.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            trailing: IconButton(
                              onPressed: () {
                                ref
                                    .read(tasksProvider.notifier)
                                    .deleteTask(task.id);
                              },
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
