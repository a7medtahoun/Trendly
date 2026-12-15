import 'package:go_router/go_router.dart';
import 'package:trendly/core/routing/app_router.dart';
import 'package:trendly/home/home_screen.dart';
import 'package:trendly/search/search_screen.dart';
import 'package:trendly/splash/splash_screen.dart';

class RouterGenerationConfig {
  static GoRouter goRouter= GoRouter(
    initialLocation: AppRouter.splash, 
    routes: [
      GoRoute(
        path: AppRouter.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRouter.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRouter.search,
        builder: (context, state) {
          var query=state.extra as String;
          return SearchScreen(query: query);
        },
      ),
    ], 
  );
}