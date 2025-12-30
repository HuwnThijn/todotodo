/// Enums for Task entity

/// Task category types
enum TaskCategory {
  work,
  personal,
  study,
  marketing,
  design,
  dev,
  meeting,
  other;

  String get displayName {
    switch (this) {
      case TaskCategory.work:
        return 'WORK';
      case TaskCategory.personal:
        return 'PERSONAL';
      case TaskCategory.study:
        return 'STUDY';
      case TaskCategory.marketing:
        return 'MARKETING';
      case TaskCategory.design:
        return 'DESIGN';
      case TaskCategory.dev:
        return 'DEV';
      case TaskCategory.meeting:
        return 'MEETING';
      case TaskCategory.other:
        return 'OTHER';
    }
  }

  static TaskCategory fromString(String value) {
    return TaskCategory.values.firstWhere(
      (e) => e.name == value.toLowerCase(),
      orElse: () => TaskCategory.other,
    );
  }
}

/// Task priority levels
enum TaskPriority {
  high,
  medium,
  low;

  String get displayName {
    switch (this) {
      case TaskPriority.high:
        return 'Cao';
      case TaskPriority.medium:
        return 'Thường';
      case TaskPriority.low:
        return 'Thấp';
    }
  }

  static TaskPriority fromString(String value) {
    return TaskPriority.values.firstWhere(
      (e) => e.name == value.toLowerCase(),
      orElse: () => TaskPriority.medium,
    );
  }
}

/// Task status types
enum TaskStatus {
  todo,
  inProgress,
  done;

  String get displayName {
    switch (this) {
      case TaskStatus.todo:
        return 'To-Do';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.done:
        return 'Done';
    }
  }

  static TaskStatus fromString(String value) {
    return TaskStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TaskStatus.todo,
    );
  }
}
