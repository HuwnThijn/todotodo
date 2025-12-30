import 'package:oziapi/models/request_model.dart';

class ChatGroup {
  late String idGroup;
  late String namegroup;
  late final List<Message> listchat;
  late DateTime created;
  late DateTime updated;
  late String idUser;
  late String label;

  ChatGroup({
    this.idGroup = '',
    this.namegroup = '',
    required this.listchat,
    required this.created,
    required this.updated,
    this.idUser = '',
    this.label = '',
  }) {
    created = DateTime.now();
  }

  ChatGroup copyWith({
    String? idGroup,
    List<Message>? listchat,
    DateTime? created,
    DateTime? updated,
    String? namegroup,
    String? idUser,
    String? label,
  }) {
    return ChatGroup(
      idGroup: idGroup ?? this.idGroup,
      namegroup: namegroup ?? this.namegroup,
      listchat: listchat ?? this.listchat,
      created: created ?? this.created,
      label: label ?? this.label,
      updated: updated ?? this.updated,
      idUser: idUser ?? this.idUser,
    );
  }
}
