import 'package:flutter/material.dart';
import 'package:ilare_task/core/dependency_injection/dependency_injection.dart';
import 'package:ilare_task/core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Ilare Task - Outlier Finder',
      routerConfig: inject<AppRouter>().config(),
    );
  }
}
