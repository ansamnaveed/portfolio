import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/splash/splash_controller.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_images.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      builder: (controller) => Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: Image(
            image: AssetImage(AppImages.logo),
            fit: BoxFit.cover,
            height: Get.height / 2,
          ),
        ),
      ),
    );
  }
}
