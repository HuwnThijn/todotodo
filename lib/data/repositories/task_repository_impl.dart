import '../../domain/entities/task_enums.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_datasource.dart';
import '../models/task_model.dart';

/// Task Repository Implementation
class TaskRepositoryImpl implements TaskRepository {
  final TaskDatasource datasource;

  TaskRepositoryImpl({required this.datasource});

  @override
  Future<void> saveTask(TaskModel task) {
    return datasource.saveTask(task);
  }

  @override
  Future<TaskModel?> getTask(String id) {
    return datasource.getTask(id);
  }

  @override
  Future<List<TaskModel>> getAllTasks() {
    return datasource.getAllTasks();
  }

  @override
  Future<List<TaskModel>> getTasksByDate(DateTime date) {
    return datasource.getTasksByDate(date);
  }

  @override
  Future<List<TaskModel>> getTasksByCategory(TaskCategory category) {
    return datasource.getTasksByCategory(category);
  }

  @override
  Future<List<TaskModel>> getTasksByStatus(TaskStatus status) {
    return datasource.getTasksByStatus(status);
  }

  @override
  Future<void> updateTask(TaskModel task) {
    return datasource.updateTask(task);
  }

  @override
  Future<void> deleteTask(String id) {
    return datasource.deleteTask(id);
  }

  @override
  Future<void> deleteTasks(List<String> ids) {
    return datasource.deleteTasks(ids);
  }

  @override
  Future<bool> hasTask(String id) {
    return datasource.hasTask(id);
  }

  @override
  Future<TaskStats> getTaskStats() {
    return datasource.getTaskStats();
  }
}
