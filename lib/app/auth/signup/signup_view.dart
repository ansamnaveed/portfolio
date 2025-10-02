import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/auth/signup/signup_controller.dart';
import 'package:portfolio/helpers/app_btn.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_field.dart';
import 'package:portfolio/helpers/app_txt.dart';
import 'package:portfolio/helpers/validators.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupController>(
      builder: (controller) => Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: Get.height * 0.1),
              AppText("Sign Up", weight: FontWeight.bold, size: 24),
              AppText("Please enter your details to create an account"),
              SizedBox(height: 32.0),
              AppField(
                controller: controller.nameController,
                hint: "Full Name",
                keyboardType: TextInputType.name,
                prefixIcon: Icons.person_outline,
                validator: validateName,
              ),
              SizedBox(height: 16.0),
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
              SizedBox(height: 16.0),
              Obx(
                () => AppField(
                  controller: controller.confirmPasswordController,
                  hint: "Confirm Password",
                  isPassword: controller.showConfirmPassword.value,
                  suffixIcon: controller.showConfirmPassword.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  onSuffixTap: () {
                    controller.showConfirmPassword.value =
                        !controller.showConfirmPassword.value;
                  },
                  prefixIcon: Icons.lock_outline,
                  validator: (value) =>
                      validatePassword(value) ??
                      validateConfirmPassword(
                        controller.passwordController.text,
                        value,
                      ),
                ),
              ),
              SizedBox(height: 32.0),
              Obx(
                () => AppBtn(
                  onPressed: controller.isFormValid.value
                      ? () async {
                          controller.handleSignup();
                        }
                      : null,
                  text: "Sign up",
                  loading: controller.loading.value,
                  bgColor: AppColors.primary,
                ),
              ),

              SizedBox(height: 18),
              Center(
                child: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText("Already have an account?"),
                      AppText(" Sign in", color: AppColors.primary),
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
