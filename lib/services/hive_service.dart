import 'package:hive/hive.dart';
import '../models/task_model.dart';

class HiveService {
  static late Box<Task> taskBox;

  static Future<void> init() async {
    taskBox = await Hive.openBox<Task>('tasks');
  }

  static List<Task> getAllTasks() {
    return taskBox.values.toList();
  }

  static void addTask(Task task) {
    taskBox.put(task.id, task);
  }

  static void updateTask(Task task) {
    taskBox.put(task.id, task);
  }

  static void deleteTask(String id) {
    taskBox.delete(id);
  }
}