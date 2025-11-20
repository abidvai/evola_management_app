import 'package:evola/view/auth/forgot_password/enter_email.dart';
import 'package:evola/view/auth/forgot_password/reset_password.dart';
import 'package:evola/view/auth/forgot_password/verify_reset_email.dart';
import 'package:evola/view/auth/provider/congratulation.dart';
import 'package:evola/view/auth/provider/provider_type.dart';
import 'package:evola/view/auth/provider/team_size.dart';
import 'package:evola/view/auth/provider/upload_cover.dart';
import 'package:evola/view/auth/provider/upload_profile.dart';
import 'package:evola/view/auth/provider/user_information.dart';
import 'package:evola/view/auth/provider/work_details.dart';
import 'package:evola/view/auth/sign_in.dart';
import 'package:evola/view/auth/sign_up.dart';
import 'package:evola/view/auth/signup_verification.dart';
import 'package:evola/view/chat/chat_details.dart';
import 'package:evola/view/chat/custom_offer.dart';
import 'package:evola/view/chat/select_service.dart';
import 'package:evola/view/customer/home_navigator.dart';
import 'package:evola/view/customer/profile/payment_history.dart';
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
import 'package:evola/view/customer/profile/profile.dart';
import 'package:evola/view/provider/home_navigator.dart';
import 'package:evola/view/provider/my_services/spacial_benefits.dart';
import 'package:evola/view/provider/profile/payment_withdraw.dart';
import 'package:evola/view/provider/profile/profile.dart';
import 'package:evola/view/provider/profile/withdraw_option.dart';
import 'package:evola/view/provider/profile/withdraw_success.dart';
import 'package:evola/view/auth/select_role.dart';
import 'package:evola/view/service/order_confirmed.dart';
import 'package:evola/view/service/order_preview.dart';
import 'package:evola/view/auth/splash_screen.dart';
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

  static final String enterEmail = '/forgot-password/enter-email';
  static final String verifyEmail = '/forgot-password/verify-email';
  static final String resetPassword = '/forgot-password/reset-password';

  //Provider Complete
  static final String selectProviderType = '/select-provider-type';
  static final String selectTeamSize = '/select-team-size';
  static final String uploadProfilePhoto = '/upload-profile-photo';
  static final String uploadCoverPhoto = '/upload-cover-photo';
  static final String userInformation = '/user-information';
  static final String workDetails = '/work-details';
  static final String congratulations = '/congratulations';

  static final String customerHome = '/customer-home';
  static final String providerHome = '/provider-home';

  static final String customerProfile = '/customer-profile';
  static final String providerProfile = '/provider-profile';

  static final String orderPreview = '/order-preview';
  static final String orderDetails = '/order-details';

  static final String chatDetails = '/chat-details';
  static final String selectRole = '/select-role';

  //Account
  static final String accountSettings = '/account-settings';
  static final String updatePassword = '/update-password';
  static final String notificationSettings = '/notification-settings';
  static final String privacyPolicy = '/privacy-policy';

  static final String paymentWithdraw = '/payment-withdraw';
  static final String paymentHistory = '/payment-history';
  static final String withdrawSuccess = '/withdraw-success';
  static final String withdrawOption = '/withdraw-option';

  //Services
  static final String myServices = '/my-api_services';
  static final String createService = '/create-service';
  static final String createServicePhotos = '/create-service-photos';
  static final String additionalServices = '/additional-api_services';
  static final String addAdditionalServices = '/add-additional-api_services';
  static final String spacialBenefits = '/spacial-benefits';
  static final String addSpacialBenefits = '/add-spacial-benefits';
  static final String orderConfirm = '/add-order-confirm';

  static final String customOffer = '/custom-offer';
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
        return SelectRoleScreen();
      },
    ),

    //AUTH
    GoRoute(
      path: CustomRouts.signIn,
      builder: (context, state) {
        return SignInScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.signUp,
      builder: (context, state) {
        return SignUpScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.signUpVerification,
      builder: (context, state) {
        return SignUpVerification();
      },
    ),
    GoRoute(
      path: CustomRouts.enterEmail,
      builder: (context, state) {
        return EnterResetEmail();
      },
    ),
    GoRoute(
      path: CustomRouts.verifyEmail,
      builder: (context, state) {
        return VerifyResetEmail();
      },
    ),
    GoRoute(
      path: CustomRouts.resetPassword,
      builder: (context, state) {
        return ResetPassword();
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
    // GoRoute(
    //   path: CustomRouts.orderPreview,
    //   builder: (context, state) {
    //     return const OrderPreviewScreen();
    //   },
    // ),
    GoRoute(
      path: CustomRouts.customerProfile,
      builder: (context, state) {
        return CustomerProfileScreen();
      },
    ),
    // GoRoute(
    //   path: CustomRouts.providerProfile,
    //   builder: (context, state) {
    //     return const ProviderProfileScreen();
    //   },
    // ),
    // GoRoute(
    //   path: CustomRouts.orderDetails,
    //   builder: (context, state) {
    //     return OrderDetailsScreen();
    //   },
    // ),
    // GoRoute(
    //   path: CustomRouts.chatDetails,
    //   builder: (context, state) {
    //     return const ChatDetailsScreen();
    //   },
    // ),
    GoRoute(
      path: CustomRouts.accountSettings,
      builder: (context, state) {
        return AccountSetting();
      },
    ),
    GoRoute(
      path: CustomRouts.updatePassword,
      builder: (context, state) {
        return UpdatePasswordScreen();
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
        return MyServicesScreen();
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
        return CreateServicePhotos();
      },
    ),
    GoRoute(
      path: CustomRouts.additionalServices,
      builder: (context, state) {
        return AdditionalServices();
      },
    ),
    GoRoute(
      path: CustomRouts.addAdditionalServices,
      builder: (context, state) {
        return AddAdditionalServices();
      },
    ),
    GoRoute(
      path: CustomRouts.spacialBenefits,
      builder: (context, state) {
        return SpacialBenefits();
      },
    ),
    GoRoute(
      path: CustomRouts.addSpacialBenefits,
      builder: (context, state) {
        return AddSpacialBenefits();
      },
    ),
    GoRoute(
      path: CustomRouts.paymentWithdraw,
      builder: (context, state) {
        return const PaymentWithdrawScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.withdrawOption,
      builder: (context, state) {
        return const WithdrawOption();
      },
    ),
    GoRoute(
      path: CustomRouts.withdrawSuccess,
      builder: (context, state) {
        return const WithdrawSuccess();
      },
    ),
    GoRoute(
      path: CustomRouts.paymentHistory,
      builder: (context, state) {
        return PaymentHistory();
      },
    ),

    // static final String congratulations = '/congratulations';
    //Provider auth complete
    GoRoute(
      path: CustomRouts.selectProviderType,
      builder: (context, state) {
        return const ProviderTypeScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.selectTeamSize,
      builder: (context, state) {
        return const TeamSizeScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.uploadProfilePhoto,
      builder: (context, state) {
        return const UploadProfileScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.uploadCoverPhoto,
      builder: (context, state) {
        return const UploadCoverScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.userInformation,
      builder: (context, state) {
        return const UserInformationScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.workDetails,
      builder: (context, state) {
        return const WorkDetailsScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.congratulations,
      builder: (context, state) {
        return const CongratulationScreen();
      },
    ),
    GoRoute(
      path: CustomRouts.orderConfirm,
      builder: (context, state) {
        return const OrderConfirmed();
      },
    ),
    // GoRoute(
    //   path: CustomRouts.customOffer,
    //   builder: (context, state) {
    //     return CustomOfferScreen();
    //   },
    // ),
  ],
);
