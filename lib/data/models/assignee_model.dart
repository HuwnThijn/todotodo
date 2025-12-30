import '../../domain/entities/assignee.dart';

/// Assignee Model with JSON serialization
class AssigneeModel extends Assignee {
  AssigneeModel({required super.id, required super.name, super.avatarUrl});

  factory AssigneeModel.fromJson(Map<String, dynamic> json) {
    return AssigneeModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      avatarUrl: json['avatarUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'avatarUrl': avatarUrl};
  }

  factory AssigneeModel.fromEntity(Assignee assignee) {
    return AssigneeModel(
      id: assignee.id,
      name: assignee.name,
      avatarUrl: assignee.avatarUrl,
    );
  }
}
