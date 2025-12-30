/// Assignee entity - represents a person assigned to a task
class Assignee {
  final String id;
  final String name;
  final String? avatarUrl;

  Assignee({required this.id, required this.name, this.avatarUrl});

  Assignee copyWith({String? id, String? name, String? avatarUrl}) {
    return Assignee(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
