import 'package:get/get.dart';
import 'package:portfolio/app/auth/signin/signin_binding.dart';
import 'package:portfolio/app/auth/signin/signin_view.dart';
import 'package:portfolio/app/auth/signup/signup_binding.dart';
import 'package:portfolio/app/auth/signup/signup_view.dart';
import 'package:portfolio/app/auth/verification/verification_binding.dart';
import 'package:portfolio/app/auth/verification/verification_view.dart';
import 'package:portfolio/app/dashboard/dashboard_binding.dart';
import 'package:portfolio/app/dashboard/dashboard_view.dart';
import 'package:portfolio/app/settings/settings_binding.dart';
import 'package:portfolio/app/settings/settings_view.dart';
import 'package:portfolio/app/splash/splash_binding.dart';
import 'package:portfolio/app/splash/splash_view.dart';
import 'routes.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashView(),
      binding: SplashBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardView(),
      binding: DashboardBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.signin,
      page: () => SigninView(),
      binding: SigninBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => SignupView(),
      binding: SignupBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.verification,
      page: () => VerificationView(),
      binding: VerificationBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => SettingsView(),
      binding: SettingsBinding(),
      transition: Transition.cupertino,
    ),
  ];
}
