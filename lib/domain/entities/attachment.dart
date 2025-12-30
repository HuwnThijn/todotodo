/// Attachment entity - represents a file attached to a task
class Attachment {
  final String id;
  final String name;
  final String url;
  final int? size;
  final String? type;

  Attachment({
    required this.id,
    required this.name,
    required this.url,
    this.size,
    this.type,
  });

  Attachment copyWith({
    String? id,
    String? name,
    String? url,
    int? size,
    String? type,
  }) {
    return Attachment(
      id: id ?? this.id,
      name: name ?? this.name,
      url: url ?? this.url,
      size: size ?? this.size,
      type: type ?? this.type,
    );
  }

  /// Format file size to human readable format
  String get formattedSize {
    if (size == null) return '';
    if (size! < 1024) return '$size B';
    if (size! < 1024 * 1024) return '${(size! / 1024).toStringAsFixed(1)} KB';
    return '${(size! / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
