
import 'package:evola/view/splash_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> isSingedIn() async {
  SharedPreferences localStorage = await SharedPreferences.getInstance();
  String? accessToken = localStorage.getString('access_token');

  if (accessToken != null) {
    return true;
  } else {
    return false;
  }
}

class CustomRouts {
  static final String splash = '/';
}

final myRoutes = GoRouter(
  routes: [
    GoRoute(
      path: CustomRouts.splash,
      builder: (context, state) {
        return const SplashScreen();
      },
    ),
  ],
);
