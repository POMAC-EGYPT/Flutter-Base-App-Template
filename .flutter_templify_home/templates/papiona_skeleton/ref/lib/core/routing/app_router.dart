import 'package:go_router/go_router.dart';

import '../../features/home/presentation/screens/home_screen.dart';
import 'route_paths.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: RoutePaths.home,
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
