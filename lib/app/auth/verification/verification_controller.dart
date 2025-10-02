import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/helpers/app_snack.dart';
import 'package:portfolio/routes/routes.dart';

class VerificationController extends GetxController {
  @override
  void onInit() {
    if (Get.arguments != null) {
      email.value = Get.arguments['email'];
      password.value = Get.arguments['password'] ?? "";
    }
    super.onInit();
  }

  RxString email = ''.obs;
  RxString password = ''.obs;

  @override
  void onClose() {
    super.onClose();
  }

  RxBool sent = false.obs;
  RxBool loading = false.obs;

  Future<void> checkAndSendEmailVerification() async {
    loading(true);
    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;

    if (user != null) {
      await user.reload();
      if (!user.emailVerified) {
        try {
          await user.sendEmailVerification();
          showSnack(
            'Verification email sent to ${user.email}.',
            isSuccess: true,
          );
          loading(false);
          sent.value = true;
          debugPrint('📧 Verification email sent.');
        } catch (e) {
          loading(false);
          showSnack('Failed to send verification email.');
          debugPrint('❌ Error sending verification email: ${e}');
        }
      } else {
        loading(false);
        await auth.signInWithEmailAndPassword(
          email: email.value,
          password: password.value,
        );
        loading(false);
        Get.offAllNamed(AppRoutes.dashboard);
      }
    } else {
      loading(false);
      showSnack('No authenticated user found.');
      debugPrint('⚠️ No authenticated user.');
    }
  }
}
