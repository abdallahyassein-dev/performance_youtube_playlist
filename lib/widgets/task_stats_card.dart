// widgets/task_stats_card.dart
import 'package:flutter/material.dart';
import '../providers/task_notifier.dart';
import '../providers/change_notifier_provider.dart';

class TaskStatsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TaskNotifier>(
      builder: (context, taskNotifier, child) {
        final totalTasks = taskNotifier.tasks.length;
        final completedTasks = taskNotifier.completedTasks.length;
        final completionRate = totalTasks > 0
            ? completedTasks / totalTasks
            : 0.0;

        return Card(
          margin: EdgeInsets.all(16),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                  icon: Icons.assignment,
                  label: 'Total',
                  value: totalTasks.toString(),
                ),
                _StatItem(
                  icon: Icons.pending_actions,
                  label: 'Pending',
                  value: (totalTasks - completedTasks).toString(),
                ),
                _StatItem(
                  icon: Icons.done_all,
                  label: 'Completed',
                  value: completedTasks.toString(),
                ),
                _StatItem(
                  icon: Icons.trending_up,
                  label: 'Progress',
                  value: '${(completionRate * 100).toInt()}%',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Theme.of(context).primaryColor),
        SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
