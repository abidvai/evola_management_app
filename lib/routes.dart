import 'package:evola/view/auth/sign_in.dart';
import 'package:evola/view/auth/sign_up.dart';
import 'package:evola/view/auth/verification.dart';
import 'package:evola/view/chat/chat_details.dart';
import 'package:evola/view/customer/home_navigator.dart';
import 'package:evola/view/profile/account_setting.dart';
import 'package:evola/view/profile/notification_settings.dart';
import 'package:evola/view/profile/privacy_policy.dart';
import 'package:evola/view/profile/update_password.dart';
import 'package:evola/view/provider/my_services/add_additional_services.dart';
import 'package:evola/view/provider/my_services/add_spacial_benefits.dart';
import 'package:evola/view/provider/my_services/additional_services.dart';
import 'package:evola/view/provider/my_services/create_service.dart';
import 'package:evola/view/provider/my_services/create_service_photos.dart';
import 'package:evola/view/provider/my_services/my_services.dart';
import 'package:evola/view/customer/order/order_details.dart';
import 'package:evola/view/profile/profile.dart';
import 'package:evola/view/provider/home_navigator.dart';
import 'package:evola/view/provider/my_services/spacial_benefits.dart';
import 'package:evola/view/select_role.dart';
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

  static final String customerHome = '/customer-home';
  static final String providerHome = '/provider-home';

  static final String profile = '/profile';

  static final String orderPreview = '/order-preview';
  static final String orderDetails = '/order-details';

  static final String chatDetails = '/chat-details';
  static final String selectRole = '/select-role';

  //Account
  static final String accountSettings = '/account-settings';
  static final String updatePassword = '/update-password';
  static final String notificationSettings = '/notification-settings';
  static final String privacyPolicy = '/privacy-policy';

  //Services
  static final String myServices = '/my-services';
  static final String createService = '/create-service';
  static final String createServicePhotos = '/create-service-photos';
  static final String additionalServices = '/additional-services';
  static final String addAdditionalServices = '/add-additional-services';
  static final String spacialBenefits = '/spacial-benefits';
  static final String addSpacialBenefits = '/add-spacial-benefits';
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
      path: CustomRouts.selectRole,
      builder: (context, state) {
        return const SelectRoleScreen();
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
      path: CustomRouts.customerHome,
      builder: (context, state) {
        return const CustomerHomeNavigator(selectedPage: 0);
      },
    ),
    GoRoute(
      path: CustomRouts.providerHome,
      builder: (context, state) {
        return const ProviderHomeNavigator(selectedPage: 0);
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
    GoRoute(
      path: CustomRouts.accountSettings,
      builder: (context, state) {
        return const AccountSetting();
      },
    ),
    GoRoute(
      path: CustomRouts.updatePassword,
      builder: (context, state) {
        return const UpdatePasswordScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.notificationSettings,
      builder: (context, state) {
        return const NotificationSettings();
      },
    ),
    GoRoute(
      path: CustomRouts.privacyPolicy,
      builder: (context, state) {
        return const PrivacyPolicyScreen();
      },
    ),

    //Services
    GoRoute(
      path: CustomRouts.myServices,
      builder: (context, state) {
        return const MyServicesScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.createService,
      builder: (context, state) {
        return const CreateServiceScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.createServicePhotos,
      builder: (context, state) {
        return const CreateServicePhotos();
      },
    ),
    GoRoute(
      path: CustomRouts.additionalServices,
      builder: (context, state) {
        return const AdditionalServices();
      },
    ),
    GoRoute(
      path: CustomRouts.spacialBenefits,
      builder: (context, state) {
        return const SpacialBenefits();
      },
    ),
    GoRoute(
      path: CustomRouts.addSpacialBenefits,
      builder: (context, state) {
        return const AddSpacialBenefits();
      },
    ),
  ],
);
