import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_task_tracker/app/theme/app_theme_mode.dart';
import 'package:flutter_task_tracker/app/theme/theme_provider.dart';
import 'package:flutter_task_tracker/core/localization/app_language.dart';
import 'package:flutter_task_tracker/core/localization/language_provider.dart';
import 'package:flutter_task_tracker/features/tasks/domain/task_filter.dart';
import 'package:flutter_task_tracker/features/tasks/presentation/providers/task_provider.dart';
import 'package:flutter_task_tracker/features/tasks/presentation/widgets/empty_tasks_view.dart';
import 'package:flutter_task_tracker/features/tasks/presentation/widgets/task_card.dart';
import 'package:flutter_task_tracker/features/tasks/presentation/widgets/task_stats_card.dart';

class TasksPage extends ConsumerStatefulWidget {
  const TasksPage({super.key});

  @override
  ConsumerState<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends ConsumerState<TasksPage> {
  static const double _spaceXS = 8;
  static const double _spaceSM = 13;
  static const double _spaceMD = 21;
  static const double _radiusSM = 13;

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

  InputBorder _inputBorder() {
    return OutlineInputBorder(borderRadius: BorderRadius.circular(_radiusSM));
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(searchedTasksProvider);
    final selectedFilter = ref.watch(taskFilterProvider);
    final stats = ref.watch(taskStatsProvider);
    final appText = ref.watch(appTextProvider);
    final selectedLanguage = ref.watch(appLanguageProvider);
    final selectedThemeMode = ref.watch(appThemeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(appText.uygulamaBasligi),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(appLanguageProvider.notifier).state = AppLanguage.tr;
            },
            child: Text(
              '🇹🇷',
              style: TextStyle(
                fontSize: 20,
                decoration: selectedLanguage == AppLanguage.tr
                    ? TextDecoration.underline
                    : null,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              ref.read(appLanguageProvider.notifier).state = AppLanguage.en;
            },
            child: Text(
              '🇬🇧',
              style: TextStyle(
                fontSize: 20,
                decoration: selectedLanguage == AppLanguage.en
                    ? TextDecoration.underline
                    : null,
              ),
            ),
          ),
          PopupMenuButton<AppThemeMode>(
            tooltip: 'Theme',
            icon: const Icon(Icons.brightness_6_outlined),
            initialValue: selectedThemeMode,
            onSelected: (mode) {
              ref.read(appThemeModeProvider.notifier).changeTheme(mode);
            },
            itemBuilder: (context) {
              return const [
                PopupMenuItem(value: AppThemeMode.light, child: Text('Light')),
                PopupMenuItem(value: AppThemeMode.dark, child: Text('Dark')),
                PopupMenuItem(
                  value: AppThemeMode.system,
                  child: Text('System'),
                ),
              ];
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(_spaceMD),
        child: Column(
          children: [
            TaskStatsCard(
              stats: stats,
              totalLabel: appText.toplam,
              activeLabel: appText.aktif,
              completedLabel: appText.tamamlanan,
            ),
            const SizedBox(height: _spaceMD),

            TextField(
              onChanged: (value) {
                // Arama metnini provider'a yazıyoruz.
                // Liste searchedTasksProvider üzerinden otomatik filtrelenir.
                ref.read(searchQueryProvider.notifier).state = value;
              },
              decoration: InputDecoration(
                hintText: appText.gorevAra,
                prefixIcon: const Icon(Icons.search),
                border: _inputBorder(),
                enabledBorder: _inputBorder(),
                focusedBorder: _inputBorder(),
              ),
            ),

            const SizedBox(height: _spaceSM),

            TextField(
              controller: _controller,
              onSubmitted: (_) => _addTask(),
              decoration: InputDecoration(
                hintText: appText.yeniGorevEkle,
                suffixIcon: IconButton(
                  onPressed: _addTask,
                  icon: const Icon(Icons.add),
                ),
                border: _inputBorder(),
                enabledBorder: _inputBorder(),
                focusedBorder: _inputBorder(),
              ),
            ),

            const SizedBox(height: _spaceSM),

            Align(
              alignment: Alignment.centerLeft,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text(appText.tumGorevler),
                      selected: selectedFilter == TaskFilter.all,
                      onSelected: (_) {
                        ref.read(taskFilterProvider.notifier).state =
                            TaskFilter.all;
                      },
                    ),
                    const SizedBox(width: _spaceXS),
                    ChoiceChip(
                      label: Text(appText.aktifGorevler),
                      selected: selectedFilter == TaskFilter.active,
                      onSelected: (_) {
                        ref.read(taskFilterProvider.notifier).state =
                            TaskFilter.active;
                      },
                    ),
                    const SizedBox(width: _spaceXS),
                    ChoiceChip(
                      label: Text(appText.tamamlananGorevler),
                      selected: selectedFilter == TaskFilter.completed,
                      onSelected: (_) {
                        ref.read(taskFilterProvider.notifier).state =
                            TaskFilter.completed;
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: _spaceMD),

            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: tasks.isEmpty
                    ? const EmptyTasksView(key: ValueKey('empty'))
                    : ListView.separated(
                        key: const ValueKey('list'),
                        itemCount: tasks.length,
                        separatorBuilder: (_, _) {
                          return const SizedBox(height: _spaceXS);
                        },
                        itemBuilder: (context, index) {
                          final task = tasks[index];

                          return TaskCard(
                            task: task,
                            onToggle: () {
                              ref
                                  .read(tasksProvider.notifier)
                                  .toggleTask(task.id);
                            },
                            onDelete: () {
                              ref
                                  .read(tasksProvider.notifier)
                                  .deleteTask(task.id);

                              ScaffoldMessenger.of(context).clearSnackBars();

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(appText.gorevSilindi),
                                  action: SnackBarAction(
                                    label: appText.geriAl,
                                    onPressed: () {
                                      ref
                                          .read(tasksProvider.notifier)
                                          .restoreTask(task);
                                    },
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
