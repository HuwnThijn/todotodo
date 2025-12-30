import '../../core/database/database_function.dart';
import '../../domain/entities/task_enums.dart';
import '../../domain/repositories/task_repository.dart';
import '../models/task_model.dart';

/// Abstract interface for Task datasource
abstract class TaskDataRepository {
  Future<void> saveTask(TaskModel task);
  Future<TaskModel?> getTask(String id);
  Future<List<TaskModel>> getAllTasks();
  Future<List<TaskModel>> getTasksByDate(DateTime date);
  Future<List<TaskModel>> getTasksByCategory(TaskCategory category);
  Future<List<TaskModel>> getTasksByStatus(TaskStatus status);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(String id);
  Future<void> deleteTasks(List<String> ids);
  Future<bool> hasTask(String id);
  Future<TaskStats> getTaskStats();
}

/// Task Datasource implementation using local database
class TaskDatasource implements TaskDataRepository {
  final dbFunction = DatabaseFunction.instance;

  @override
  Future<void> saveTask(TaskModel task) async {
    await dbFunction.saveTaskData(task);
  }

  @override
  Future<TaskModel?> getTask(String id) async {
    final tasks = await dbFunction.getAllTasks();
    return tasks.where((t) => t.id == id).firstOrNull;
  }

  @override
  Future<List<TaskModel>> getAllTasks() async {
    return await dbFunction.getAllTasks();
  }

  @override
  Future<List<TaskModel>> getTasksByDate(DateTime date) async {
    final tasks = await dbFunction.getAllTasks();
    return tasks.where((t) {
      if (t.deadline != null) {
        return t.deadline!.year == date.year &&
            t.deadline!.month == date.month &&
            t.deadline!.day == date.day;
      }
      if (t.startTime != null) {
        return t.startTime!.year == date.year &&
            t.startTime!.month == date.month &&
            t.startTime!.day == date.day;
      }
      return false;
    }).toList();
  }

  @override
  Future<List<TaskModel>> getTasksByCategory(TaskCategory category) async {
    final tasks = await dbFunction.getAllTasks();
    return tasks.where((t) => t.category == category).toList();
  }

  @override
  Future<List<TaskModel>> getTasksByStatus(TaskStatus status) async {
    final tasks = await dbFunction.getAllTasks();
    return tasks.where((t) => t.status == status).toList();
  }

  @override
  Future<void> updateTask(TaskModel task) async {
    await dbFunction.updateTask(task);
  }

  @override
  Future<void> deleteTask(String id) async {
    await dbFunction.deleteTask(id);
  }

  @override
  Future<void> deleteTasks(List<String> ids) async {
    await dbFunction.deleteTasks(ids);
  }

  @override
  Future<bool> hasTask(String id) async {
    final task = await getTask(id);
    return task != null;
  }

  @override
  Future<TaskStats> getTaskStats() async {
    final tasks = await dbFunction.getAllTasks();
    final completed = tasks.where((t) => t.status == TaskStatus.done).length;
    final pending = tasks.where((t) => t.status != TaskStatus.done).length;
    final now = DateTime.now();
    final overdue = tasks.where((t) {
      if (t.deadline == null) return false;
      return t.deadline!.isBefore(now) && t.status != TaskStatus.done;
    }).length;

    return TaskStats(
      total: tasks.length,
      completed: completed,
      pending: pending,
      overdue: overdue,
      completionRate: tasks.isEmpty ? 0.0 : completed / tasks.length,
    );
  }
}
