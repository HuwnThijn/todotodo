import 'dart:convert';
import 'dart:ui';

import '../../data/models/groupchatai_model.dart';
import '../../data/models/smoking_data_model.dart';
import '../../data/models/task_model.dart';
import '../enums/database_enum.dart';
import '../provider/setup_service_locator.dart';
import 'database_impl.dart';

class DatabaseFunction {
  static final DatabaseFunction _instance = DatabaseFunction._internal();
  static DatabaseFunction get instance => _instance;
  factory DatabaseFunction() => _instance;

  final dataImpl = serviceLocator<DatabaseImpl>();
  DatabaseFunction._internal();

  /// get isOnboarding
  /// return [bool]
  Future<bool> getIsOnboarding() async {
    final data = await dataImpl.getKey(KeyDatabase.isOnboarding.name);
    return data.isNotEmpty;
  }

  /// set isOnboarding
  /// return [void]
  /// param [isOnboarding] bool
  Future<void> setIsOnboarding(bool isOnboarding) async {
    await dataImpl.setKey(
      KeyDatabase.isOnboarding.name,
      isOnboarding ? 'true' : '',
    );
  }

  Future<bool> saveSmokingData(SmokingDataModel smokingData) async {
    try {
      await dataImpl.setKey(
        KeyDatabase.smokingData.name,
        jsonEncode(smokingData),
      );
      return true;
    } catch (e) {
      // TODO
      return false;
    }
  }

  Future<SmokingDataModel?> getSmokingData() async {
    final data = await dataImpl.getKey(KeyDatabase.smokingData.name);
    if (data.isNotEmpty) {
      final json = jsonDecode(data);
      return SmokingDataModel.fromJson(json);
    }
    return null;
  }

  Future<bool> deleteSmokingData() async {
    try {
      await dataImpl.deleteKey(KeyDatabase.smokingData.name);
      return true;
    } catch (e) {
      // TODO
      return false;
    }
  }

  Future<bool> hasSmokingData() async {
    final data = await dataImpl.getKey(KeyDatabase.smokingData.name);
    return data.isNotEmpty;
  }

  /// save language
  /// return [void]
  /// param [language] String
  Future<void> saveLanguage(Map<String, String> language) async {
    await dataImpl.setKey(KeyDatabase.language.name, jsonEncode(language));
  }

  Future<void> saveCurrency(Map<String, String> currency) async {
    await dataImpl.setKey(KeyDatabase.currency.name, jsonEncode(currency));
  }

  /// get language
  /// return [String]
  /// param [defaultLanguage] String
  Future<Map<String, String>> getLanguage() async {
    final data = await dataImpl.getKey(KeyDatabase.language.name);
    if (data.isNotEmpty) {
      final json = jsonDecode(data);
      return Map<String, String>.from(json);
    }
    return {'code': PlatformDispatcher.instance.locale.languageCode};
  }

  Future<Map<String, String>?> getCurrency() async {
    final data = await dataImpl.getKey(KeyDatabase.currency.name);
    if (data.isNotEmpty) {
      final json = jsonDecode(data);
      return Map<String, String>.from(json);
    }
    return {'code': PlatformDispatcher.instance.locale.countryCode!};
  }

  /// save pregnancy
  /// return [void]
  /// param [isSetup] bool
  Future<void> savePregnancy(Map<String, dynamic> data) async {
    await dataImpl.setKey(KeyDatabase.pregnancy.name, jsonEncode(data));
  }

  /// get pregnancy
  /// return [Map<String, dynamic>?]
  /// param []
  Future<Map<String, dynamic>?> getPregnancy() async {
    final data = await dataImpl.getKey(KeyDatabase.pregnancy.name);
    if (data.isNotEmpty) {
      final json = jsonDecode(data);
      return Map<String, dynamic>.from(json);
    }
    return null;
  }

  /// save chat ai
  /// return [bool]
  /// param [chatGroup] GroupchataiModel
  Future<bool> saveChatAi(GroupchataiModel chatGroup) async {
    final list = await getListChatAi();
    final oldItem = list
        .where((element) => element.idGroup == chatGroup.idGroup)
        .firstOrNull;
    if (oldItem != null) {
      oldItem.listchat.clear();
      oldItem.listchat.addAll(chatGroup.listchat);
      oldItem.label = chatGroup.label;
      oldItem.namegroup = chatGroup.namegroup;
      oldItem.updated = DateTime.now();
    } else {
      list.insert(0, chatGroup);
    }

    try {
      await dataImpl.setKey(
        KeyDatabase.historychatai.name,
        jsonEncode(list.map((e) => e.toJson()).toList()),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// get list chat ai
  /// return [List<GroupchataiModel>]
  Future<List<GroupchataiModel>> getListChatAi() async {
    final data = await dataImpl.getKey(KeyDatabase.historychatai.name);
    if (data.isNotEmpty) {
      return List.from(
        jsonDecode(data),
      ).map((e) => GroupchataiModel.fromJson(e)).toList();
    }
    return [];
  }

  /// delete chat ai
  /// return [bool]
  /// param [idGroup] String
  Future<bool> deleteChatAi(String idGroup) async {
    final list = await getListChatAi();
    try {
      if (list.isNotEmpty) {
        final itemRemove = list
            .where((element) => element.idGroup == idGroup)
            .firstOrNull;
        if (itemRemove != null) {
          list.remove(itemRemove);
          await dataImpl.setKey(
            KeyDatabase.historychatai.name,
            jsonEncode(list.map((e) => e.toJson()).toList()),
          );
        }
      }
    } catch (e) {
      return false;
    }
    return true;
  }

  /// delete ids chat ai
  /// return [bool]
  Future<bool> deleteIdsChatAi(List<String> ids) async {
    final list = await getListChatAi();
    try {
      if (list.isNotEmpty) {
        list.removeWhere((element) => ids.contains(element.idGroup));
        await dataImpl.setKey(
          KeyDatabase.historychatai.name,
          jsonEncode(list.map((e) => e.toJson()).toList()),
        );
      }
    } catch (e) {
      return false;
    }
    return true;
  }

  // ==================== TASK OPERATIONS ====================

  /// Save a new task
  Future<bool> saveTaskData(TaskModel task) async {
    try {
      final list = await getAllTasks();
      // Check if task already exists, update if so
      final existingIndex = list.indexWhere((t) => t.id == task.id);
      if (existingIndex != -1) {
        list[existingIndex] = task;
      } else {
        list.insert(0, task);
      }
      await dataImpl.setKey(
        KeyDatabase.tasks.name,
        jsonEncode(list.map((e) => e.toJson()).toList()),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get all tasks
  Future<List<TaskModel>> getAllTasks() async {
    final data = await dataImpl.getKey(KeyDatabase.tasks.name);
    if (data.isNotEmpty) {
      return List.from(
        jsonDecode(data),
      ).map((e) => TaskModel.fromJson(e)).toList();
    }
    return [];
  }

  /// Update a task
  Future<bool> updateTask(TaskModel task) async {
    try {
      final list = await getAllTasks();
      final index = list.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        list[index] = task;
        await dataImpl.setKey(
          KeyDatabase.tasks.name,
          jsonEncode(list.map((e) => e.toJson()).toList()),
        );
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Delete a task by id
  Future<bool> deleteTask(String id) async {
    try {
      final list = await getAllTasks();
      list.removeWhere((t) => t.id == id);
      await dataImpl.setKey(
        KeyDatabase.tasks.name,
        jsonEncode(list.map((e) => e.toJson()).toList()),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Delete multiple tasks by ids
  Future<bool> deleteTasks(List<String> ids) async {
    try {
      final list = await getAllTasks();
      list.removeWhere((t) => ids.contains(t.id));
      await dataImpl.setKey(
        KeyDatabase.tasks.name,
        jsonEncode(list.map((e) => e.toJson()).toList()),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Check if any tasks exist
  Future<bool> hasTasks() async {
    final data = await dataImpl.getKey(KeyDatabase.tasks.name);
    return data.isNotEmpty;
  }
}
