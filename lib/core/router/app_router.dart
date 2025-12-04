import 'package:go_router/go_router.dart';
import 'package:ilare_task/features/input/presentation/view/input_screen.dart';
import 'package:ilare_task/features/result/presentation/view/result_screen.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AppRouter {
  AppRouter();

  final GoRouter _router = GoRouter(
    initialLocation: '/input',
    routes: [
      GoRoute(
        path: '/input',
        name: 'input',
        builder: (context, state) {
          return const InputScreen();
        },
      ),
      GoRoute(
        path: '/result/:outlier',
        name: 'result',
        builder: (context, state) {
          final outlier = int.tryParse(state.pathParameters['outlier'] ?? '');
          return ResultScreen(outlier: outlier ?? 0);
        },
      ),
    ],
  );

  GoRouter config() => _router;
}
