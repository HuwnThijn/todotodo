import 'assignee.dart';
import 'attachment.dart';
import 'task_enums.dart';

/// Task entity - represents a task/todo item
class Task {
  final String id;
  final String title;
  final String? description;
  final TaskCategory category;
  final TaskPriority priority;
  final TaskStatus status;
  final DateTime? startTime;
  final DateTime? endTime;
  final DateTime? deadline;
  final double progress;
  final List<Assignee> assignees;
  final List<Attachment> attachments;
  final DateTime createdAt;
  final DateTime updatedAt;

  Task({
    required this.id,
    required this.title,
    this.description,
    this.category = TaskCategory.other,
    this.priority = TaskPriority.medium,
    this.status = TaskStatus.todo,
    this.startTime,
    this.endTime,
    this.deadline,
    this.progress = 0.0,
    this.assignees = const [],
    this.attachments = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    TaskCategory? category,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? deadline,
    double? progress,
    List<Assignee>? assignees,
    List<Attachment>? attachments,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      deadline: deadline ?? this.deadline,
      progress: progress ?? this.progress,
      assignees: assignees ?? this.assignees,
      attachments: attachments ?? this.attachments,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Check if task is overdue
  bool get isOverdue {
    if (deadline == null) return false;
    return DateTime.now().isAfter(deadline!) && status != TaskStatus.done;
  }

  /// Check if task is due today
  bool get isDueToday {
    if (deadline == null) return false;
    final now = DateTime.now();
    return deadline!.year == now.year &&
        deadline!.month == now.month &&
        deadline!.day == now.day;
  }

  /// Get formatted time range
  String get timeRange {
    if (startTime == null || endTime == null) return '';
    final startHour = startTime!.hour.toString().padLeft(2, '0');
    final startMinute = startTime!.minute.toString().padLeft(2, '0');
    final endHour = endTime!.hour.toString().padLeft(2, '0');
    final endMinute = endTime!.minute.toString().padLeft(2, '0');
    return '$startHour:$startMinute - $endHour:$endMinute';
  }
}
