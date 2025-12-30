import 'package:flutter/material.dart';
import 'package:oziquitsmoking/app/todo_todo.dart';

import 'core/provider/setup_service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setUpServiceLocator();
  runApp(const TodoTodo());
}
