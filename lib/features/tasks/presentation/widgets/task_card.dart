import 'package:flutter/material.dart';

import '../../domain/task.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    required this.task,
    required this.onToggle,
    required this.onDelete,
    super.key,
  });

  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  static const double _radiusSM = 13;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 21),
        decoration: BoxDecoration(
          color: colorScheme.error,
          borderRadius: BorderRadius.circular(_radiusSM),
        ),
        child: Icon(Icons.delete_outline, color: colorScheme.onError),
      ),
      child: Card(
        elevation: 0,
        child: ListTile(
          leading: Checkbox(
            value: task.isCompleted,
            onChanged: (_) => onToggle(),
          ),
          title: Text(
            task.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
              color: task.isCompleted
                  ? colorScheme.onSurface.withValues(alpha: 0.45)
                  : colorScheme.onSurface,
            ),
          ),
          subtitle: Text(
            _formatCreatedAt(task.createdAt),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          trailing: Icon(
            Icons.chevron_left,
            color: colorScheme.onSurface.withValues(alpha: 0.35),
          ),
        ),
      ),
    );
  }

  String _formatCreatedAt(DateTime date) {
    // Bu projede basit format kullanıyoruz.
    // İleride intl paketi ile daha gelişmiş tarih formatı ekleyebiliriz.
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();

    return '$day.$month.$year';
  }
}
