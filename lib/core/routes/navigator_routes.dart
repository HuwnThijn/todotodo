import 'package:flutter/cupertino.dart';

import 'routes.dart';
class NavigatorRoutes {
  NavigatorRoutes._();
  static dynamic getRoutes(RouteSettings settings) {
    switch (settings.name) {
      case Routes.homePage:
        {
          // const page = HomePage();
          final page = SizedBox();
          return CupertinoPageRoute(
            builder: ((context) => page),
            settings: const RouteSettings(name: Routes.homePage),
          );
        }
    //   case Routes.languagePage:
    //     {
    //       final page = SizedBox();
    //       return CupertinoPageRoute(
    //         builder: ((context) => page),
    //         settings: const RouteSettings(name: Routes.languagePage),
    //       );
    //     }
    //   case Routes.onboardingPage:
    //     {
    //       const page = OnboadingPage();
    //       return CupertinoPageRoute(
    //         builder: ((context) => page),
    //         settings: const RouteSettings(name: Routes.onboardingPage),
    //       );
    //     }
    //   case Routes.loadingPage:
    //     {
    //       const page = LoadingPage();
    //       return CupertinoPageRoute(
    //         builder: ((context) => page),
    //         settings: const RouteSettings(name: Routes.loadingPage),
    //       );
    //     }
    //   case Routes.overallProgressPage:
    //     {
    //       const page = OverallProgressPage();
    //       return CupertinoPageRoute(
    //         builder: ((context) => page),
    //         settings: const RouteSettings(name: Routes.overallProgressPage),
    //       );
    //     } 
    //   case Routes.healthImprovementPage:
    //     {
    //       final page = HearthImprovementPage();
    //       return CupertinoPageRoute(
    //         builder: ((context) => page),
    //         settings: const RouteSettings(name: Routes.healthImprovementPage),
    //       );
    //     }

    //   case Routes.chatAiPage:
    //     {
    //       const page = ChatAiPage();
    //       return CupertinoPageRoute(
    //         builder: ((context) => page),
    //         settings: const RouteSettings(name: Routes.chatAiPage),
    //       );
    //     }
    //   case Routes.historyChatAiPage:
    //     {
    //       final page = HistoryChatAiPage(
    //         chatAiUsecasesController: settings.arguments as dynamic,
    //       );
    //       return CupertinoPageRoute(
    //         builder: ((context) => page),
    //         settings: const RouteSettings(name: Routes.historyChatAiPage),
    //       );
    //     }
    }

    return null;
  }
}
