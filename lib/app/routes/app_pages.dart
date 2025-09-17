import 'package:get/get.dart';

import '../modules/AppAppearanceScreen/bindings/app_appearance_screen_binding.dart';
import '../modules/AppAppearanceScreen/views/app_appearance_screen_view.dart';
import '../modules/BlockedUserScreen/bindings/blocked_user_screen_binding.dart';
import '../modules/BlockedUserScreen/views/blocked_user_screen_view.dart';
import '../modules/ChangePasswordScreen/bindings/change_password_screen_binding.dart';
import '../modules/ChangePasswordScreen/views/change_password_screen_view.dart';
import '../modules/CongratsScreen/bindings/congrats_screen_binding.dart';
import '../modules/CongratsScreen/views/congrats_screen_view.dart';
import '../modules/FAQScreen/bindings/f_a_q_screen_binding.dart';
import '../modules/FAQScreen/views/f_a_q_screen_view.dart';
import '../modules/HelpSupportScreen/bindings/help_support_screen_binding.dart';
import '../modules/HelpSupportScreen/views/help_support_screen_view.dart';
import '../modules/LivechatScreen/bindings/livechat_screen_binding.dart';
import '../modules/LivechatScreen/views/livechat_screen_view.dart';
import '../modules/NewconnectionScreen/bindings/newconnection_screen_binding.dart';
import '../modules/NewconnectionScreen/views/newconnection_screen_view.dart';
import '../modules/NotificationScreen/bindings/notification_screen_binding.dart';
import '../modules/NotificationScreen/views/notification_screen_view.dart';
import '../modules/ProfilePrivacyScreen/bindings/profile_privacy_screen_binding.dart';
import '../modules/ProfilePrivacyScreen/views/profile_privacy_screen_view.dart';
import '../modules/SubscriptionScreen/bindings/subscription_screen_binding.dart';
import '../modules/SubscriptionScreen/views/subscription_screen_view.dart';
import '../modules/Temporary/Home/tempHomeBinding.dart';
import '../modules/Temporary/Home/temp_Home.dart';
import '../modules/Temporary/temp_bottom_Bar.dart';
import '../modules/Temporary/temp_bottom_Binding.dart';
import '../modules/TermaAndCondationScreen/bindings/terma_and_condation_screen_binding.dart';
import '../modules/TermaAndCondationScreen/views/terma_and_condation_screen_view.dart';
import '../modules/ThirdPartyIntegrationScreen/bindings/third_party_integration_screen_binding.dart';
import '../modules/ThirdPartyIntegrationScreen/views/third_party_integration_screen_view.dart';
import '../modules/VedioCallScreen/bindings/vedio_call_screen_binding.dart';
import '../modules/VedioCallScreen/views/vedio_call_screen_view.dart';
import '../modules/accountAndSecurityScreen/bindings/account_and_security_screen_binding.dart';
import '../modules/accountAndSecurityScreen/views/account_and_security_screen_view.dart';
import '../modules/audioCallScreen/bindings/audio_call_screen_binding.dart';
import '../modules/audioCallScreen/views/audio_call_screen_view.dart';
import '../modules/chat/bindings/chat_binding.dart';
import '../modules/chat/views/screen/chat_screen.dart';
import '../modules/chateDetailScreen/bindings/chate_detail_screen_binding.dart';
import '../modules/chateDetailScreen/views/chate_detail_screen_view.dart';
import '../modules/commentDetailScreen/bindings/comment_detail_screen_binding.dart';
import '../modules/commentDetailScreen/views/comment_detail_screen_view.dart';
import '../modules/createNewPasswordScreen/bindings/create_new_password_screen_binding.dart';
import '../modules/createNewPasswordScreen/views/create_new_password_screen_view.dart';
import '../modules/discoveryPreferencesScreen/bindings/discovery_preferences_screen_binding.dart';
import '../modules/discoveryPreferencesScreen/views/discovery_preferences_screen_view.dart';
import '../modules/eamilVerifactionScreen/bindings/eamil_verifaction_screen_binding.dart';
import '../modules/eamilVerifactionScreen/views/eamil_verifaction_screen_view.dart';
import '../modules/editProfile/bindings/edit_profile_bindings.dart';
import '../modules/editProfile/views/screen/edit_profile.dart';
import '../modules/forgotPasswordScreen/bindings/forgot_password_screen_binding.dart';
import '../modules/forgotPasswordScreen/views/forgot_password_screen_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/screen/home_view.dart';
import '../modules/loginScreen/bindings/login_screen_binding.dart';
import '../modules/loginScreen/views/login_screen_view.dart';
import '../modules/loginWithEmailScreen/bindings/login_with_email_screen_binding.dart';
import '../modules/loginWithEmailScreen/views/login_with_email_screen_view.dart';
import '../modules/match_screen/binding/match_binding.dart';
import '../modules/match_screen/view/screen/match_screen.dart';
import '../modules/navigation/bindings/navigation_binding.dart';
import '../modules/navigation/views/navigation_screen.dart';
import '../modules/onBoardingScreen/bindings/on_boarding_screen_binding.dart';
import '../modules/onBoardingScreen/views/on_boarding_screen_view.dart';
import '../modules/otpVerificationSceen/bindings/otp_verification_sceen_binding.dart';
import '../modules/otpVerificationSceen/views/otp_verification_sceen_view.dart';
import '../modules/privacyPloicyScreen/bindings/privacy_ploicy_screen_binding.dart';
import '../modules/privacyPloicyScreen/views/privacy_ploicy_screen_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_screen.dart';
import '../modules/settingScrren/bindings/setting_scrren_binding.dart';
import '../modules/settingScrren/views/setting_scrren_view.dart';
import '../modules/signUpScreen/bindings/sign_up_screen_binding.dart';
import '../modules/signUpScreen/views/screen/NDIS_number_screen.dart';
import '../modules/signUpScreen/views/screen/sign_up_screen_view.dart';
import '../modules/splashScreen/bindings/splash_screen_binding.dart';
import '../modules/splashScreen/views/splash_screen_view.dart';
import '../modules/test/bindings/test_binding.dart';
import '../modules/test/views/test_view.dart';
import '../modules/userDetailScreen/bindings/user_detail_screen_binding.dart';
import '../modules/userDetailScreen/views/user_detail_screen_view.dart';
import '../modules/video_player/bindings/video_player_binding.dart';
import '../modules/video_player/views/video_player_view.dart';
import '../modules/welcomeScreen/bindings/welcome_screen_binding.dart';
import '../modules/welcomeScreen/views/welcome_screen_view.dart';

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
    GetPage(
      name: _Paths.USER_DETAIL_SCREEN,
      page: () => UserDetailScreenView(),
      binding: UserDetailScreenBinding(),
    ),
    GetPage(
      name: _Paths.COMMENT_DETAIL_SCREEN,
      page: () => const CommentDetailScreenView(),
      binding: CommentDetailScreenBinding(),
    ),
    GetPage(
      name: _Paths.NEWCONNECTION_SCREEN,
      page: () => const NewconnectionScreenView(),
      binding: NewconnectionScreenBinding(),
    ),
    GetPage(
      name: _Paths.SUBSCRIPTION_SCREEN,
      page: () => SubscriptionScreenView(),
      binding: SubscriptionScreenBinding(),
    ),
    // GetPage(
    //   name: _Paths.VEDIO_CALL_SCREEN,
    //   page: () => const CallAcceptDeclinePage(),
    //   binding: VedioCallScreenBinding(),
    // ),

    GetPage(
      name: _Paths.TEST,
      page: () => const TestView(),
      binding: TestBinding(),
    ),
    GetPage(
      name: _Paths.LIVECHAT_SCREEN,
      page: () => LivechatScreenView(),
      binding: LivechatScreenBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_PRIVACY_SCREEN,
      page: () => const ProfilePrivacyScreenView(),
      binding: ProfilePrivacyScreenBinding(),
    ),
    GetPage(
      name: _Paths.CONGRATS_SCREEN,
      page: () => CongratsScreenView(),
      binding: CongratsScreenBinding(),
    ),
    GetPage(
      name: _Paths.EAMIL_VERIFACTION_SCREEN,
      page: () => const EamilVerifactionScreenView(),
      binding: EamilVerifactionScreenBinding(),
    ),

///// Temporary files\\\\\\\\

    GetPage(
      name: _Paths.temp_Bottom,
      page: () => const TempBottomBarView(),
      binding: TempBottomBinding(),
    ),

    GetPage(
      name: _Paths.temp_Home,
      page: () => HomeTab(),
      binding: TempHomeBinding(),
      transition: CustomTransitions.defaultTransition(),
    ),
    GetPage(
      name: _Paths.VIDEO_PLAYER,
      page: () =>  VideoPlayerView(),
      binding: VideoPlayerBinding(),
    ),
  ];
}
