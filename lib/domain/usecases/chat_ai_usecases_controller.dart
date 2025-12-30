import 'package:oziquitsmoking/data/models/groupchatai_model.dart';
import 'package:oziquitsmoking/domain/repositories/chat_ai_repository.dart'
    as domain;
import 'package:oziquitsmoking/data/datasources/chatai_local_datasource.dart';
import 'package:oziquitsmoking/data/repositories/chatai_repository_impl.dart';

class ChatAiUsecasesController implements domain.ChatAiRepository {
  final ChataiRepositoryImpl _repository;
  ChatAiUsecasesController()
    : _repository = ChataiRepositoryImpl(
        localDatasource: ChataiLocalDatasource(),
      );

  @override
  Future<void> addChatai(GroupchataiModel chatai) {
    return _repository.addChatai(chatai);
  }

  @override
  Future<void> deleteChatai(GroupchataiModel chatai) {
    return _repository.deleteChatai(chatai);
  }

  @override
  Future<void> deleteIdsChatai(List<String> ids) {
    return _repository.deleteIdsChatai(ids);
  }

  @override
  Future<List<GroupchataiModel>> getAllChatai() {
    return _repository.getAllChatai();
  }

  @override
  Future<void> updateChatai(GroupchataiModel chatai) {
    return _repository.updateChatai(chatai);
  }
}
