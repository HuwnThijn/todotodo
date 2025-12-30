import 'package:oziquitsmoking/core/database/database_function.dart';
import 'package:oziquitsmoking/data/models/groupchatai_model.dart';

abstract class ChatAiRepository {
  Future<void> addChatai(GroupchataiModel chatai);
  Future<List<GroupchataiModel>> getAllChatai();
  Future<void> deleteChatai(GroupchataiModel chatai);
  Future<void> updateChatai(GroupchataiModel chatai);
  Future<void> deleteIdsChatai(List<String> ids);
}

class ChataiLocalDatasource implements ChatAiRepository {
  // Add data Locally

  final dbFunction = DatabaseFunction.instance;

  @override
  Future<void> addChatai(GroupchataiModel chatai) {
    return dbFunction.saveChatAi(chatai);
  }

  @override
  Future<void> deleteChatai(GroupchataiModel chatai) {
    return dbFunction.deleteChatAi(chatai.idGroup);
  }

  @override
  Future<List<GroupchataiModel>> getAllChatai() {
    return dbFunction.getListChatAi();
  }

  @override
  Future<void> updateChatai(GroupchataiModel chatai) {
    return dbFunction.saveChatAi(chatai);
  }

  @override
  Future<void> deleteIdsChatai(List<String> ids) {
    return dbFunction.deleteIdsChatAi(ids);
  }
}
