import '../../data/datasources/task_datasource.dart';
import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../entities/task_enums.dart';
import '../repositories/task_repository.dart';

/// Task Usecases Controller - entry point for task operations
class TaskUsecasesController implements TaskRepository {
  final TaskRepositoryImpl _repository;

  TaskUsecasesController()
    : _repository = TaskRepositoryImpl(datasource: TaskDatasource());

  @override
  Future<void> saveTask(TaskModel task) {
    return _repository.saveTask(task);
  }

  @override
  Future<TaskModel?> getTask(String id) {
    return _repository.getTask(id);
  }

  @override
  Future<List<TaskModel>> getAllTasks() {
    return _repository.getAllTasks();
  }

  @override
  Future<List<TaskModel>> getTasksByDate(DateTime date) {
    return _repository.getTasksByDate(date);
  }

  @override
  Future<List<TaskModel>> getTasksByCategory(TaskCategory category) {
    return _repository.getTasksByCategory(category);
  }

  @override
  Future<List<TaskModel>> getTasksByStatus(TaskStatus status) {
    return _repository.getTasksByStatus(status);
  }

  @override
  Future<void> updateTask(TaskModel task) {
    return _repository.updateTask(task);
  }

  @override
  Future<void> deleteTask(String id) {
    return _repository.deleteTask(id);
  }

  @override
  Future<void> deleteTasks(List<String> ids) {
    return _repository.deleteTasks(ids);
  }

  @override
  Future<bool> hasTask(String id) {
    return _repository.hasTask(id);
  }

  @override
  Future<TaskStats> getTaskStats() {
    return _repository.getTaskStats();
  }

  /// Create a new task with auto-generated id and timestamps
  Future<void> createTask({
    required String title,
    String? description,
    TaskCategory category = TaskCategory.other,
    TaskPriority priority = TaskPriority.medium,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? deadline,
  }) {
    final task = TaskModel.create(
      title: title,
      description: description,
      category: category,
      priority: priority,
      startTime: startTime,
      endTime: endTime,
      deadline: deadline,
    );
    return saveTask(task);
  }

  /// Get today's tasks
  Future<List<TaskModel>> getTodayTasks() {
    return getTasksByDate(DateTime.now());
  }

  /// Mark task as completed
  Future<void> completeTask(String id) async {
    final task = await getTask(id);
    if (task != null) {
      final updatedTask = TaskModel(
        id: task.id,
        title: task.title,
        description: task.description,
        category: task.category,
        priority: task.priority,
        status: TaskStatus.done,
        startTime: task.startTime,
        endTime: task.endTime,
        deadline: task.deadline,
        progress: 1.0,
        assignees: task.assignees,
        attachments: task.attachments,
        createdAt: task.createdAt,
        updatedAt: DateTime.now(),
      );
      await updateTask(updatedTask);
    }
  }

  /// Update task progress
  Future<void> updateTaskProgress(String id, double progress) async {
    final task = await getTask(id);
    if (task != null) {
      final updatedTask = TaskModel(
        id: task.id,
        title: task.title,
        description: task.description,
        category: task.category,
        priority: task.priority,
        status: progress >= 1.0 ? TaskStatus.done : task.status,
        startTime: task.startTime,
        endTime: task.endTime,
        deadline: task.deadline,
        progress: progress,
        assignees: task.assignees,
        attachments: task.attachments,
        createdAt: task.createdAt,
        updatedAt: DateTime.now(),
      );
      await updateTask(updatedTask);
    }
  }
}
