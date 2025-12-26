import 'package:riverpod/riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/task_model.dart';
import '../services/hive_service.dart';

final taskProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  return TaskNotifier();
});

class TaskNotifier extends StateNotifier<List<Task>> {
  TaskNotifier() : super(HiveService.getAllTasks());

  void addTask({
    required String title,
    String? description,
    String category = 'General',
    String priority = 'Medium',
    DateTime? deadline,
    String? attachmentPath,
  }) {
    final task = Task(
      id: const Uuid().v4(),
      title: title,
      description: description,
      category: category,
      priority: priority,
      deadline: deadline,
      createdAt: DateTime.now(),
      attachmentPath: attachmentPath,
    );
    HiveService.addTask(task);
    state = [...state, task];
  }

  void updateTask(Task updatedTask) {
    HiveService.updateTask(updatedTask);
    state = [
      for (final task in state)
        if (task.id == updatedTask.id) updatedTask else task,
    ];
  }

  void deleteTask(String id) {
    HiveService.deleteTask(id);
    state = state.where((task) => task.id != id).toList();
  }

  void toggleComplete(String id) {
    final task = state.firstWhere((t) => t.id == id);
    task.isCompleted = !task.isCompleted;
    updateTask(task);
  }

  // Filters & Sorting
  List<Task> filterByCategory(String category) {
    return state.where((task) => task.category == category).toList();
  }

  List<Task> filterByPriority(String priority) {
    return state.where((task) => task.priority == priority).toList();
  }

  void sortByDeadline() {
    state = List.from(state)
      ..sort((a, b) {
        if (a.deadline == null) return 1;
        if (b.deadline == null) return -1;
        return a.deadline!.compareTo(b.deadline!);
      });
  }

  void sortByCreationDate() {
    state = List.from(state)..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }
}

// Stats provider
final statsProvider = Provider<Map<String, int>>((ref) {
  final tasks = ref.watch(taskProvider);
  final total = tasks.length;
  final completed = tasks.where((t) => t.isCompleted).length;
  final pending = total - completed;
  return {'total': total, 'completed': completed, 'pending': pending};
});