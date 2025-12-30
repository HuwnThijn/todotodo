
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oziapi/requests/request_server.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../database/database_impl.dart';
import '../database/sqlite_database.dart';
import 'messagingservice.dart';
import 'shared.dart';

late GetIt serviceLocator;
Future<void> setUpServiceLocator() async {
  serviceLocator = GetIt.instance;
  Shared.instance.setPackageInfo(await PackageInfo.fromPlatform());
  serviceLocator.registerSingleton<DatabaseImpl>(DatabaseImpl());
  serviceLocator.registerSingleton<MessagingService>(MessagingService());
  //serviceLocator.registerSingleton<AdmobController>(AdmobController());
  serviceLocator.registerSingleton<SqliteDatabase>(SqliteDatabase());
  serviceLocator.registerSingleton<ImagePicker>(ImagePicker());
  serviceLocator.registerSingleton<Request>(Request());
}
