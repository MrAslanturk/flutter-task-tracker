import 'package:flutter/material.dart';

import '../../domain/task_stats.dart';

class TaskStatsCard extends StatelessWidget {
  const TaskStatsCard({
    required this.stats,
    required this.totalLabel,
    required this.activeLabel,
    required this.completedLabel,
    super.key,
  });

  final TaskStats stats;
  final String totalLabel;
  final String activeLabel;
  final String completedLabel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            _StatsItem(label: totalLabel, value: stats.total),
            _StatsDivider(),
            _StatsItem(label: activeLabel, value: stats.active),
            _StatsDivider(),
            _StatsItem(label: completedLabel, value: stats.completed),
          ],
        ),
      ),
    );
  }
}

class _StatsItem extends StatelessWidget {
  const _StatsItem({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value.toString(),
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _StatsDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 32,
      color: Theme.of(context).dividerColor.withValues(alpha: 0.4),
    );
  }
}
