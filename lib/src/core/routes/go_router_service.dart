import 'package:go_router/go_router.dart';
import 'package:painter_test_project/src/core/presentation/pages/home_screen.dart';
import 'package:painter_test_project/src/core/routes/go_redirectes.dart';
import 'package:painter_test_project/src/core/routes/go_routes.dart';
import 'package:painter_test_project/src/modules/auth/presentation/pages/auth_screen.dart';

GoRouter router = GoRouter(
  initialLocation: RoutesMain.auth,
  redirect: GoRedirectes.redirect,
  routes: [
    GoRoute(path: RoutesMain.auth, builder: (context, state) => AuthScreen()),
    GoRoute(path: RoutesMain.home, builder: (context, state) => HomeScreen()),
  ],
);
