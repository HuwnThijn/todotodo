import '../../domain/entities/task.dart';
import '../../domain/entities/task_enums.dart';
import 'assignee_model.dart';
import 'attachment_model.dart';

/// Task Model with JSON serialization
class TaskModel extends Task {
  TaskModel({
    required super.id,
    required super.title,
    super.description,
    super.category,
    super.priority,
    super.status,
    super.startTime,
    super.endTime,
    super.deadline,
    super.progress,
    super.assignees,
    super.attachments,
    required super.createdAt,
    required super.updatedAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      category: TaskCategory.fromString(json['category'] ?? 'other'),
      priority: TaskPriority.fromString(json['priority'] ?? 'medium'),
      status: TaskStatus.fromString(json['status'] ?? 'todo'),
      startTime: json['startTime'] != null
          ? DateTime.parse(json['startTime'])
          : null,
      endTime: json['endTime'] != null ? DateTime.parse(json['endTime']) : null,
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'])
          : null,
      progress: (json['progress'] ?? 0.0).toDouble(),
      assignees:
          (json['assignees'] as List<dynamic>?)
              ?.map((e) => AssigneeModel.fromJson(e))
              .toList() ??
          [],
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map((e) => AttachmentModel.fromJson(e))
              .toList() ??
          [],
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category.name,
      'priority': priority.name,
      'status': status.name,
      'startTime': startTime?.toIso8601String(),
      'endTime': endTime?.toIso8601String(),
      'deadline': deadline?.toIso8601String(),
      'progress': progress,
      'assignees': assignees
          .map((e) => AssigneeModel.fromEntity(e).toJson())
          .toList(),
      'attachments': attachments
          .map((e) => AttachmentModel.fromEntity(e).toJson())
          .toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      category: task.category,
      priority: task.priority,
      status: task.status,
      startTime: task.startTime,
      endTime: task.endTime,
      deadline: task.deadline,
      progress: task.progress,
      assignees: task.assignees,
      attachments: task.attachments,
      createdAt: task.createdAt,
      updatedAt: task.updatedAt,
    );
  }

  /// Create a new task with generated ID and timestamps
  factory TaskModel.create({
    required String title,
    String? description,
    TaskCategory category = TaskCategory.other,
    TaskPriority priority = TaskPriority.medium,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? deadline,
  }) {
    final now = DateTime.now();
    return TaskModel(
      id: '${now.millisecondsSinceEpoch}',
      title: title,
      description: description,
      category: category,
      priority: priority,
      status: TaskStatus.todo,
      startTime: startTime,
      endTime: endTime,
      deadline: deadline,
      progress: 0.0,
      createdAt: now,
      updatedAt: now,
    );
  }
}
