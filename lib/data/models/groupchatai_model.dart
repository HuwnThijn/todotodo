import 'package:oziapi/models/request_model.dart';
import 'package:oziquitsmoking/domain/entities/chat_group.dart';

class GroupchataiModel extends ChatGroup {
  GroupchataiModel({
    required super.listchat,
    required super.created,
    required super.updated,
    super.idGroup,
    super.namegroup,
    super.idUser,
    super.label,
  });

  factory GroupchataiModel.fromJson(Map<String, dynamic> json) {
    return GroupchataiModel(
      listchat: List.from(
        json['listchat'] ?? [],
      ).map((e) => Message.fromJson(e)).toList(),
      created: DateTime.parse(json['created'] ?? DateTime.now().toString()),
      updated: DateTime.parse(json['updated'] ?? DateTime.now().toString()),
      idGroup: json['idGroup'],
      namegroup: json['namegroup'],
      idUser: json['idUser'],
      label: json['label'],
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['listchat'] = listchat.map((e) => e.toJson()).toList();
    data['created'] = created.toString();
    data['updated'] = updated.toString();
    data['idGroup'] = idGroup;
    data['namegroup'] = namegroup;
    data['idUser'] = idUser;
    data['label'] = label;
    return data;
  }
}
