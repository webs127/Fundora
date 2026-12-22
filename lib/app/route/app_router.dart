import 'package:flutter/material.dart';
import 'package:fundora/app/route/route_constants.dart';
import 'package:fundora/feature/allocate/presentation/allocate.dart';
import 'package:fundora/feature/auth/presentation/login_page.dart';
import 'package:fundora/feature/auth/presentation/register_page.dart';
import 'package:fundora/feature/auth/presentation/splash_page.dart';
import 'package:fundora/feature/categories/presentation/add_category.dart';
import 'package:fundora/feature/categories/presentation/categories.dart';
import 'package:fundora/feature/history/presentation/history.dart';
import 'package:fundora/feature/home/presentation/home.dart';
import 'package:fundora/navigation/app_navigation.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static GlobalKey<NavigatorState> get navigatorKey => _rootNavigatorKey;
  //static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RouteConstants.splash,
    routes: [
      GoRoute(
        path: RouteConstants.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: RouteConstants.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: RouteConstants.register,
        builder: (context, state) => const RegisterPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ScaffoldWithNavBar(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.home,
                builder: (context, state) => HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.allocate,
                builder: (context, state) => AllocatePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.categories,
                routes: [
                  GoRoute(
                    name: '/categories/add-category',
                    path: RouteConstants.addCategory,
                    builder: (context, state) => AddCategoryPage(),
                  ),
                ],
                builder: (context, state) => CategoriesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.history,
                builder: (context, state) => HistoryPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
