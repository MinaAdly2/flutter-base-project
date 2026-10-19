import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/router/app_routes.dart';
import 'package:flutter_base_project/features/localization_example/presentation/screens/localization_example_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> mainNavigatorKey =
      GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    navigatorKey: mainNavigatorKey,
    initialLocation: "/",
    routes: [
      GoRoute(
        path: AppRoutes.localizationExampleScreen,
        builder: (context, state) => LocalizationExampleScreen(),
      ),
    ],
  );
}
