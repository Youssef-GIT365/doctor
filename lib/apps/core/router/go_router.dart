import 'package:doctor/apps/features/auth/presentation/screens/choose_role_view.dart';
import 'package:doctor/apps/features/home/home_view.dart';
import 'package:doctor/apps/features/on_bording/on_Boarding_view.dart';
import 'package:doctor/apps/features/splash/splash_view.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: "/",
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashView()),
      GoRoute(
        path: '/on_boarding',
        builder: (context, state) => const OnboardingView(),
      ),
      GoRoute(
        path: '/choose_role',
        builder: (context, state) => const ChooseRoleView(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeView()),
    ],
  );
}

