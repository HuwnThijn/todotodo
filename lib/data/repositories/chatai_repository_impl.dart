import 'package:oziquitsmoking/data/datasources/chatai_local_datasource.dart';
import 'package:oziquitsmoking/data/models/groupchatai_model.dart';

class ChataiRepositoryImpl implements ChatAiRepository {
  final ChataiLocalDatasource localDatasource;

  ChataiRepositoryImpl({required this.localDatasource});
  @override
  Future<void> addChatai(GroupchataiModel chatai) {
    return localDatasource.addChatai(chatai);
  }

  @override
  Future<void> deleteChatai(GroupchataiModel chatai) {
    return localDatasource.deleteChatai(chatai);
  }

  @override
  Future<List<GroupchataiModel>> getAllChatai() {
    return localDatasource.getAllChatai();
  }

  @override
  Future<void> updateChatai(GroupchataiModel chatai) {
    return localDatasource.updateChatai(chatai);
  }

  @override
  Future<void> deleteIdsChatai(List<String> ids) {
    return localDatasource.deleteIdsChatai(ids);
  }
}
