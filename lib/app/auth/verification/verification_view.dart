import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/helpers/app_btn.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_txt.dart';
import 'package:portfolio/helpers/validators.dart';
import 'package:portfolio/routes/routes.dart';
import 'verification_controller.dart';

class VerificationView extends StatelessWidget {
  const VerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VerificationController>(
      builder: (controller) => Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: Get.height * 0.1),
              AppText("Email Verification", weight: FontWeight.bold, size: 24),
              AppText("App requires to protect your account."),
              SizedBox(height: 32.0),
              Row(
                children: [
                  Icon(Icons.mail_outline_rounded, color: AppColors.primary),
                  SizedBox(width: 10),
                  Obx(
                    () => controller.sent.isTrue
                        ? Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText("Email sent", weight: FontWeight.w700),
                                AppText(
                                  "Check your email for the verification link.\nIf you don't see it, check your spam, promotions, or junk folders. After you verify your email, you can log in.",
                                  size: 12,
                                  weight: FontWeight.w400,
                                ),
                              ],
                            ),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                "Sending to email",
                                weight: FontWeight.w700,
                              ),
                              AppText(
                                "We'll send the code code to ${maskEmail(controller.email.value)}.",
                                size: 12,
                                weight: FontWeight.w400,
                              ),
                            ],
                          ),
                  ),
                ],
              ),
              SizedBox(height: 23),
              Obx(
                () => controller.sent.isTrue
                    ? AppBtn(
                        loading: controller.loading.value,
                        onPressed: () {
                          Get.offAllNamed(AppRoutes.signin);
                        },

                        text: "Back to Sign In",
                      )
                    : AppBtn(
                        loading: controller.loading.value,
                        onPressed: () async {
                          controller.checkAndSendEmailVerification();
                        },
                        text: "Send",
                        bgColor: AppColors.primary,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
