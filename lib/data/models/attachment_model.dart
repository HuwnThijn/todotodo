import '../../domain/entities/attachment.dart';

/// Attachment Model with JSON serialization
class AttachmentModel extends Attachment {
  AttachmentModel({
    required super.id,
    required super.name,
    required super.url,
    super.size,
    super.type,
  });

  factory AttachmentModel.fromJson(Map<String, dynamic> json) {
    return AttachmentModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      url: json['url'] ?? '',
      size: json['size'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'url': url, 'size': size, 'type': type};
  }

  factory AttachmentModel.fromEntity(Attachment attachment) {
    return AttachmentModel(
      id: attachment.id,
      name: attachment.name,
      url: attachment.url,
      size: attachment.size,
      type: attachment.type,
    );
  }
}
