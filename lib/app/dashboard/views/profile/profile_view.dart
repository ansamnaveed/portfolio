import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/dashboard/dashboard_controller.dart';
import 'package:portfolio/app/dashboard/views/profile/components/profile_bar.dart';
import 'package:portfolio/helpers/app_btn.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'components/about_box.dart';
import 'components/profile_loader.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  final DashboardController dashboardController =
      Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Obx(
        () => dashboardController.loading.isTrue
            ? ProfileLoader()
            : Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        ProfileBar(dashboardController: dashboardController),
                        SizedBox(height: 16),
                        AppBtn(
                          onPressed: () {},
                          text: "Set Status",
                          fontSize: 14,
                          iconSize: 16,
                          height: 30,
                          bgColor: Theme.of(context).scaffoldBackgroundColor,
                          fontColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          icon: Icons.emoji_emotions_outlined,
                        ),
                        SizedBox(height: 16),
                        AboutBox(),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
