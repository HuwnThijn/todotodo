import 'package:flutter/material.dart';
import 'package:oziquitsmoking/core/provider/shared.dart';
import 'package:oziquitsmoking/core/routes/navigator_routes.dart';
import 'package:oziquitsmoking/core/theme/theme.dart';
import 'package:oziquitsmoking/l10n/arb/app_localizations.dart';

import '../core/routes/routes.dart';
import '../features/home/home_page.dart';

class TodoTodo extends StatefulWidget {
  const TodoTodo({super.key});

  @override
  State<TodoTodo> createState() => _TodoTodoState();
}

class _TodoTodoState extends State<TodoTodo> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: Shared.instance.packageInfo.appName,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(1), devicePixelRatio: 1),
          child: child!,
        );
      },
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: Shared.instance.themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Shared.instance.locale,
      onGenerateRoute: (settings) => NavigatorRoutes.getRoutes(settings),
      initialRoute: Routes.root,
      home: HomePage(),
    );
  }
}
