import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome_icons.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/dashboard/dashboard_controller.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_txt.dart';

import 'about_sheet.dart';

class AboutBox extends StatelessWidget {
  AboutBox({super.key});

  final DashboardController dashboardController =
      Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        border: Border.all(
          color: Get.isDarkMode ? Colors.white12 : Colors.black12,
        ),
        color: Get.isDarkMode ? Colors.white12 : Colors.black12,
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () {
          Get.bottomSheet(AboutSheet(), isScrollControlled: true);
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppText("About", weight: FontWeight.bold, size: 14),
                  Spacer(),
                  Icon(FontAwesome.edit, size: 20, color: AppColors.primary),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  AppText("· ", size: 24),
                  AppText(
                    "👋 Hi, I'm ${dashboardController.userProfile.value?["name"]}",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
