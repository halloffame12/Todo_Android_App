import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/date_utils.dart';  // ← No alias anymore
import '../screens/add_edit_task_screen.dart';
import 'category_chip.dart';
import 'priority_indicator.dart';

class TaskCard extends ConsumerWidget {
  final Task task;
  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Color priorityColor = switch (task.priority) {
      'High' => AppColors.highPriority,
      'Medium' => AppColors.mediumPriority,
      'Low' => AppColors.lowPriority,
      _ => Colors.grey,
    };

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => AddEditTaskScreen(task: task)),
      ),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Checkbox(
                value: task.isCompleted,
                onChanged: (_) => ref.read(taskProvider.notifier).toggleComplete(task.id),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                        color: task.isCompleted ? Colors.grey : null,
                      ),
                    ),
                    if (task.description != null) ...[
                      const SizedBox(height: 4),
                      Text(task.description!, style: Theme.of(context).textTheme.bodyMedium),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        CategoryChip(category: task.category),
                        const SizedBox(width: 12),
                        if (task.deadline != null)
                          Text(
                            'Due: ${DateFormatter.formatDate(task.deadline)}',
                            style: const TextStyle(fontSize: 12),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              PriorityIndicator(color: priorityColor),
            ],
          ),
        ),
      ),
    );
  }
}