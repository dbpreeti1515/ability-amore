import 'package:get/get.dart';

import 'package:ability_amore/app/modules/AppAppearanceScreen/bindings/app_appearance_screen_binding.dart';
import 'package:ability_amore/app/modules/AppAppearanceScreen/views/app_appearance_screen_view.dart';
import 'package:ability_amore/app/modules/BlockedUserScreen/bindings/blocked_user_screen_binding.dart';
import 'package:ability_amore/app/modules/BlockedUserScreen/views/blocked_user_screen_view.dart';
import 'package:ability_amore/app/modules/ChangePasswordScreen/bindings/change_password_screen_binding.dart';
import 'package:ability_amore/app/modules/ChangePasswordScreen/views/change_password_screen_view.dart';
import 'package:ability_amore/app/modules/FAQScreen/bindings/f_a_q_screen_binding.dart';
import 'package:ability_amore/app/modules/FAQScreen/views/f_a_q_screen_view.dart';
import 'package:ability_amore/app/modules/HelpSupportScreen/bindings/help_support_screen_binding.dart';
import 'package:ability_amore/app/modules/HelpSupportScreen/views/help_support_screen_view.dart';
import 'package:ability_amore/app/modules/NotificationScreen/bindings/notification_screen_binding.dart';
import 'package:ability_amore/app/modules/NotificationScreen/views/notification_screen_view.dart';
import 'package:ability_amore/app/modules/TermaAndCondationScreen/bindings/terma_and_condation_screen_binding.dart';
import 'package:ability_amore/app/modules/TermaAndCondationScreen/views/terma_and_condation_screen_view.dart';
import 'package:ability_amore/app/modules/ThirdPartyIntegrationScreen/bindings/third_party_integration_screen_binding.dart';
import 'package:ability_amore/app/modules/ThirdPartyIntegrationScreen/views/third_party_integration_screen_view.dart';
import 'package:ability_amore/app/modules/accountAndSecurityScreen/bindings/account_and_security_screen_binding.dart';
import 'package:ability_amore/app/modules/accountAndSecurityScreen/views/account_and_security_screen_view.dart';
import 'package:ability_amore/app/modules/audioCallScreen/bindings/audio_call_screen_binding.dart';
import 'package:ability_amore/app/modules/audioCallScreen/views/audio_call_screen_view.dart';
import 'package:ability_amore/app/modules/chat/bindings/chat_binding.dart';
import 'package:ability_amore/app/modules/chat/views/screen/chat_screen.dart';
import 'package:ability_amore/app/modules/chateDetailScreen/bindings/chate_detail_screen_binding.dart';
import 'package:ability_amore/app/modules/chateDetailScreen/views/chate_detail_screen_view.dart';
import 'package:ability_amore/app/modules/createNewPasswordScreen/bindings/create_new_password_screen_binding.dart';
import 'package:ability_amore/app/modules/createNewPasswordScreen/views/create_new_password_screen_view.dart';
import 'package:ability_amore/app/modules/discoveryPreferencesScreen/bindings/discovery_preferences_screen_binding.dart';
import 'package:ability_amore/app/modules/discoveryPreferencesScreen/views/discovery_preferences_screen_view.dart';
import 'package:ability_amore/app/modules/editProfile/bindings/edit_profile_bindings.dart';
import 'package:ability_amore/app/modules/editProfile/views/screen/edit_profile.dart';
import 'package:ability_amore/app/modules/forgotPasswordScreen/bindings/forgot_password_screen_binding.dart';
import 'package:ability_amore/app/modules/forgotPasswordScreen/views/forgot_password_screen_view.dart';
import 'package:ability_amore/app/modules/home/bindings/home_binding.dart';
import 'package:ability_amore/app/modules/home/views/screen/home_view.dart';
import 'package:ability_amore/app/modules/loginScreen/bindings/login_screen_binding.dart';
import 'package:ability_amore/app/modules/loginScreen/views/login_screen_view.dart';
import 'package:ability_amore/app/modules/loginWithEmailScreen/bindings/login_with_email_screen_binding.dart';
import 'package:ability_amore/app/modules/loginWithEmailScreen/views/login_with_email_screen_view.dart';
import 'package:ability_amore/app/modules/match_screen/binding/match_binding.dart';
import 'package:ability_amore/app/modules/match_screen/view/screen/match_screen.dart';
import 'package:ability_amore/app/modules/navigation/views/navigation_screen.dart';
import 'package:ability_amore/app/modules/onBoardingScreen/bindings/on_boarding_screen_binding.dart';
import 'package:ability_amore/app/modules/onBoardingScreen/views/on_boarding_screen_view.dart';
import 'package:ability_amore/app/modules/otpVerificationSceen/bindings/otp_verification_sceen_binding.dart';
import 'package:ability_amore/app/modules/otpVerificationSceen/views/otp_verification_sceen_view.dart';
import 'package:ability_amore/app/modules/privacyPloicyScreen/bindings/privacy_ploicy_screen_binding.dart';
import 'package:ability_amore/app/modules/privacyPloicyScreen/views/privacy_ploicy_screen_view.dart';
import 'package:ability_amore/app/modules/profile/bindings/profile_binding.dart';
import 'package:ability_amore/app/modules/profile/views/profile_screen.dart';
import 'package:ability_amore/app/modules/settingScrren/bindings/setting_scrren_binding.dart';
import 'package:ability_amore/app/modules/settingScrren/views/setting_scrren_view.dart';
import 'package:ability_amore/app/modules/signUpScreen/bindings/sign_up_screen_binding.dart';
import 'package:ability_amore/app/modules/splashScreen/bindings/splash_screen_binding.dart';
import 'package:ability_amore/app/modules/splashScreen/views/splash_screen_view.dart';
import 'package:ability_amore/app/modules/welcomeScreen/bindings/welcome_screen_binding.dart';
import 'package:ability_amore/app/modules/welcomeScreen/views/welcome_screen_view.dart';

import '../modules/navigation/bindings/navigation_binding.dart';
import '../modules/signUpScreen/views/screen/sign_up_screen_view.dart';

part 'app_routes.dart';

class CustomTransitions {
  static Transition defaultTransition() {
    return Transition.fade;
  }

  static Transition slideLeftTransition() {
    return Transition.leftToRight;
  }

  static Transition slideRightTransition() {
    return Transition.rightToLeft;
  }

  static Transition scaleTransition() {
    return Transition.zoom;
  }
}

// Add more transition methods as needed

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomePage(),
      binding: HomeBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => SplashScreenView(),
      binding: SplashScreenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.ON_BOARDING_SCREEN,
      page: () => OnBoardingScreenView(),
      binding: OnBoardingScreenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.WELCOME_SCREEN,
      page: () => WelcomeScreenView(),
      binding: WelcomeScreenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.LOGIN_SCREEN,
      page: () => LoginScreenView(),
      binding: LoginScreenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.OTP_VERIFICATION_SCEEN,
      page: () => OtpVerificationSceenView(),
      binding: OtpVerificationSceenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.LOGIN_WITH_EMAIL_SCREEN,
      page: () => LoginWithEmailScreenView(),
      binding: LoginWithEmailScreenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD_SCREEN,
      page: () => ForgotPasswordScreenView(),
      binding: ForgotPasswordScreenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.CREATE_NEW_PASSWORD_SCREEN,
      page: () => CreateNewPasswordScreenView(),
      binding: CreateNewPasswordScreenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.SIGN_UP_SCREEN,
      page: () => SignUpScreenView(),
      binding: SignUpScreenBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.NAVIGATION_SCREEN,
      page: () => NavigationScreen(),
      binding: NavigationBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.MATCH_SCREEN,
      page: () => MatchScreen(),
      binding: MatchBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.PROFILE_SCREEN,
      page: () => ProfileScreen(),
      binding: ProfileBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.CHAT_SCREEN,
      page: () => ChatScreen(),
      binding: ChatBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE_SCREEN,
      page: () => EditProfileScreen(),
      binding: EditProfileBindings(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.CHATE_DETAIL_SCREEN,
      page: () => ChateDetailScreenView(),
      binding: ChateDetailScreenBinding(),
    ),
    GetPage(
      name: _Paths.AUDIO_CALL_SCREEN,
      page: () => AudioCallScreenView(),
      binding: AudioCallScreenBinding(),
    ),
    GetPage(
      name: _Paths.SETTING_SCRREN,
      page: () => SettingScrrenView(),
      binding: SettingScrrenBinding(),
    ),
    GetPage(
      name: _Paths.DISCOVERY_PREFERENCES_SCREEN,
      page: () => DiscoveryPreferencesScreenView(),
      binding: DiscoveryPreferencesScreenBinding(),
    ),
    GetPage(
      name: _Paths.PRIVACY_PLOICY_SCREEN,
      page: () => PrivacyPloicyScreenView(),
      binding: PrivacyPloicyScreenBinding(),
    ),
    GetPage(
      name: _Paths.ACCOUNT_AND_SECURITY_SCREEN,
      page: () => AccountAndSecurityScreenView(),
      binding: AccountAndSecurityScreenBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION_SCREEN,
      page: () => NotificationScreenView(),
      binding: NotificationScreenBinding(),
    ),
    GetPage(
      name: _Paths.APP_APPEARANCE_SCREEN,
      page: () => AppAppearanceScreenView(),
      binding: AppAppearanceScreenBinding(),
    ),
    GetPage(
      name: _Paths.HELP_SUPPORT_SCREEN,
      page: () => HelpSupportScreenView(),
      binding: HelpSupportScreenBinding(),
    ),
    GetPage(
      name: _Paths.TERMA_AND_CONDATION_SCREEN,
      page: () => TermaAndCondationScreenView(),
      binding: TermaAndCondationScreenBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD_SCREEN,
      page: () => ChangePasswordScreenView(),
      binding: ChangePasswordScreenBinding(),
    ),
    GetPage(
      name: _Paths.THIRD_PARTY_INTEGRATION_SCREEN,
      page: () => ThirdPartyIntegrationScreenView(),
      binding: ThirdPartyIntegrationScreenBinding(),
    ),
    GetPage(
      name: _Paths.F_A_Q_SCREEN,
      page: () => FAQScreenView(),
      binding: FAQScreenBinding(),
    ),
    GetPage(
      name: _Paths.BLOCKED_USER_SCREEN,
      page: () => BlockedUserScreenView(),
      binding: BlockedUserScreenBinding(),
    ),
  ];
}
