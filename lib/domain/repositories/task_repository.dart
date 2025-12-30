import '../../data/models/task_model.dart';
import '../entities/task_enums.dart';

/// Task Repository Interface
abstract class TaskRepository {
  /// Save a new task
  Future<void> saveTask(TaskModel task);

  /// Get a task by id
  Future<TaskModel?> getTask(String id);

  /// Get all tasks
  Future<List<TaskModel>> getAllTasks();

  /// Get tasks by date
  Future<List<TaskModel>> getTasksByDate(DateTime date);

  /// Get tasks by category
  Future<List<TaskModel>> getTasksByCategory(TaskCategory category);

  /// Get tasks by status
  Future<List<TaskModel>> getTasksByStatus(TaskStatus status);

  /// Update a task
  Future<void> updateTask(TaskModel task);

  /// Delete a task by id
  Future<void> deleteTask(String id);

  /// Delete multiple tasks by ids
  Future<void> deleteTasks(List<String> ids);

  /// Check if task exists
  Future<bool> hasTask(String id);

  /// Get task statistics
  Future<TaskStats> getTaskStats();
}

/// Task statistics model
class TaskStats {
  final int total;
  final int completed;
  final int pending;
  final int overdue;
  final double completionRate;

  TaskStats({
    required this.total,
    required this.completed,
    required this.pending,
    required this.overdue,
    required this.completionRate,
  });
}
