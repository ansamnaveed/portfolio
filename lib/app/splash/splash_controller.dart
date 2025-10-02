import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:portfolio/routes/routes.dart';

class SplashController extends GetxController {
  @override
  void onReady() async {
    Timer(const Duration(seconds: 3), () async {
      final auth = FirebaseAuth.instance;
      final user = auth.currentUser;
      if (user != null) {
        try {
          await user.reload();
          final refreshedUser = auth.currentUser;
          if (refreshedUser == null) {
            Get.offAllNamed(AppRoutes.signin);
            return;
          }

          if (!refreshedUser.emailVerified) {
            Get.offAllNamed(
              AppRoutes.verification,
              arguments: {"email": refreshedUser.email},
            );
          } else {
            Get.offAllNamed(AppRoutes.dashboard);
          }
        } catch (e) {
          print("User reload failed: $e");
          await auth.signOut();
          Get.offAllNamed(AppRoutes.signin);
        }
      } else {
        Get.offAllNamed(AppRoutes.signin);
      }
    });
    super.onReady();
  }
}
