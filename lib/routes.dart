import 'package:evola/view/auth/sign_in.dart';
import 'package:evola/view/auth/sign_up.dart';
import 'package:evola/view/auth/verification.dart';
import 'package:evola/view/chat/chat_details.dart';
import 'package:evola/view/home_navigator.dart';
import 'package:evola/view/order/order_details.dart';
import 'package:evola/view/profile/profile.dart';
import 'package:evola/view/service/order_preview.dart';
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
  static final String signUpVerification = '/sign-up-verification';

  static final String home = '/home';

  static final String profile = '/profile';

  static final String orderPreview = '/order-preview';
  static final String orderDetails = '/order-details';

  static final String chatDetails = '/chat-details';
}

final myRoutes = GoRouter(
  routes: [
    GoRoute(
      path: CustomRouts.splash,
      builder: (context, state) {
        return const HomeNavigator(selectedPage: 0);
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
      path: CustomRouts.signUpVerification,
      builder: (context, state) {
        final query = state.uri.queryParameters;
        return SignUpVerification(email: query['email']!);
      },
    ),
    GoRoute(
      path: CustomRouts.home,
      builder: (context, state) {
        return const HomeNavigator(selectedPage: 0);
      },
    ),
    GoRoute(
      path: CustomRouts.orderPreview,
      builder: (context, state) {
        return const OrderPreviewScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.profile,
      builder: (context, state) {
        return const ProfileScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.orderDetails,
      builder: (context, state) {
        return const OrderDetailsScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.chatDetails,
      builder: (context, state) {
        return const ChatDetailsScreen();
      },
    ),
  ],
);
