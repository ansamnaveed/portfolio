import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome_icons.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/auth/signin/signin_controller.dart';
import 'package:portfolio/helpers/app_btn.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_field.dart';
import 'package:portfolio/helpers/app_txt.dart';
import 'package:portfolio/helpers/validators.dart';
import 'package:portfolio/routes/routes.dart';

class SigninView extends StatelessWidget {
  const SigninView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SigninController>(
      builder: (controller) => Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: Get.height * 0.1),
              AppText("Welcome", weight: FontWeight.bold, size: 24),
              AppText("Please sign in to continue"),
              SizedBox(height: 32.0),
              AppField(
                controller: controller.emailController,
                hint: "Email",
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email_outlined,
                validator: validateEmail,
              ),
              SizedBox(height: 16.0),
              Obx(
                () => AppField(
                  controller: controller.passwordController,
                  hint: "Password",
                  isPassword: controller.showPassword.value,
                  suffixIcon: controller.showPassword.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  onSuffixTap: () {
                    controller.showPassword.value =
                        !controller.showPassword.value;
                  },
                  prefixIcon: Icons.lock_outline,
                  validator: validatePassword,
                ),
              ),
              SizedBox(height: 8.0),
              Align(
                alignment: Alignment.topRight,
                child: AppText(
                  "Forgot your password?",
                  color: AppColors.primary,
                  weight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 32.0),

              Obx(
                () => AppBtn(
                  onPressed: controller.isFormValid.value
                      ? () async {
                          controller.handleLogin();
                        }
                      : null,
                  text: "Sign in",
                  loading: controller.loading.value,
                  bgColor: AppColors.primary,
                ),
              ),
              SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Divider(color: AppColors.grayScale, height: 1),
                  ),
                  SizedBox(width: 8),
                  AppText(
                    "OR",
                    color: AppColors.grayScale,
                    weight: FontWeight.w700,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Divider(color: AppColors.grayScale, height: 1),
                  ),
                ],
              ),
              SizedBox(height: 18),
              Obx(
                () => AppBtn(
                  onPressed: () {
                    controller.handleGoogleLogin();
                  },
                  text: "Continue with Google",
                  loading: controller.googleLoading.value,
                  bgColor: Theme.of(context).scaffoldBackgroundColor,
                  fontColor: Colors.white,
                  borderColor: Colors.white,
                  icon: FontAwesome.google,
                ),
              ),
              SizedBox(height: 18),
              Center(
                child: InkWell(
                  onTap: () {
                    Get.toNamed(AppRoutes.signup);
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText("Don't have an account?"),
                      AppText(" Sign up", color: AppColors.primary),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
