import 'package:oziquitsmoking/data/models/groupchatai_model.dart';

abstract class ChatAiRepository {
  Future<void> addChatai(GroupchataiModel chatai);
  Future<List<GroupchataiModel>> getAllChatai();
  Future<void> deleteChatai(GroupchataiModel chatai);
  Future<void> updateChatai(GroupchataiModel chatai);
  Future<void> deleteIdsChatai(List<String> ids);
}
