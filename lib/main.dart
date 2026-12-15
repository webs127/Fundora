import 'package:flutter/material.dart';
import 'package:fundora/app/route/app_router.dart';
import 'package:fundora/core/DI/injection.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CategoryProvider(
            createCategory: createCategory,
            getCategories: getCategories,
            deleteCategory: deleteCategory
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'Fundora',
        debugShowCheckedModeBanner: false,
        scrollBehavior: const _AppScrollBehavior(),
        routeInformationProvider: AppRouter.router.routeInformationProvider,
        routeInformationParser: AppRouter.router.routeInformationParser,
        routerDelegate: AppRouter.router.routerDelegate,
      ),
    );
  }
}

class _AppScrollBehavior extends ScrollBehavior {
  const _AppScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics();
  }
}
