import 'package:evola/view/auth/sign_in.dart';
import 'package:evola/view/auth/sign_up.dart';
import 'package:evola/view/home.dart';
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

  //Auth
  static final String signIn = '/sign-in';
  static final String signUp = '/sign-up';

  static final String home = '/home';
}

final myRoutes = GoRouter(
  routes: [
    GoRoute(
      path: CustomRouts.splash,
      builder: (context, state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.signIn,
      builder: (context, state) {
        return const SignInScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.signUp,
      builder: (context, state) {
        return const SignUpScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.home,
      builder: (context, state) {
        return const HomeScreen();
      },
    ),
  ],
);
