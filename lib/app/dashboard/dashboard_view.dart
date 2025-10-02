import 'package:flutter/material.dart';
import 'package:fluttericon/linecons_icons.dart';
import 'package:get/get.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_txt.dart';
import 'package:portfolio/routes/routes.dart';
import 'dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          shadowColor: Colors.transparent,
          actions: [
            InkWell(
              onTap: () {
                Get.toNamed(AppRoutes.settings);
              },
              child: Container(
                padding: EdgeInsets.all(10),
                child: Icon(Linecons.cog, size: 18),
              ),
            ),
            SizedBox(width: 10),
          ],
          backgroundColor: Colors.transparent,
          scrolledUnderElevation: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                controller.dashboard[controller.currentIndex.value]['name'],
                size: 20,
                weight: FontWeight.bold,
              ),
              AppText(
                controller.dashboard[controller
                    .currentIndex
                    .value]['description'],
                color: Get.isDarkMode ? Colors.white54 : Colors.black,
              ),
            ],
          ),
        ),
        body: controller.dashboard[controller.currentIndex.value]['view'],
        bottomNavigationBar: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.all(8),
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Get.isDarkMode ? Colors.black : AppColors.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: List.generate(
              controller.dashboard.length,
              (i) => InkWell(
                onTap: () {
                  controller.changePage(i);
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  width: (Get.width / controller.dashboard.length) - 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: controller.currentIndex.value == i
                        ? Get.isDarkMode
                              ? AppColors.txtBlack
                              : Colors.white
                        : Colors.transparent,
                  ),
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    spacing: 6,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        controller.dashboard[i]['icon'],
                        color: controller.currentIndex.value == i
                            ? AppColors.primary
                            : Get.isDarkMode
                            ? Colors.blueGrey
                            : AppColors.txtBlack,
                      ),
                      AppText(
                        controller.dashboard[i]['name'],
                        size: 12,
                        weight: controller.currentIndex.value == i
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: controller.currentIndex.value == i
                            ? AppColors.primary
                            : Get.isDarkMode
                            ? Colors.blueGrey
                            : AppColors.txtBlack,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
