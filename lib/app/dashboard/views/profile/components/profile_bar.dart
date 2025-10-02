import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome_icons.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/dashboard/dashboard_controller.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_txt.dart';

class ProfileBar extends StatelessWidget {
  final DashboardController dashboardController;
  ProfileBar({super.key, required this.dashboardController});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 35,
          backgroundColor: AppColors.grayScale,
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl:
                  dashboardController.userProfile.value?["photoUrl"] ?? "",
              errorWidget: (context, url, error) => Center(
                child: AppText(
                  dashboardController.userProfile.value?["name"][0],
                  size: 40,
                  color: AppColors.primary,
                  weight: FontWeight.bold,
                ),
              ),
              fit: BoxFit.cover,
              width: 70,
              height: 70,
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: AppText(
                      dashboardController.userProfile.value?["name"] ??
                          " ",
                      size: 18,
                      maxLines: 2,
                      weight: FontWeight.bold,
                    ),
                  ),
                  Icon(FontAwesome.edit, color: AppColors.primary, size: 20),
                ],
              ),
              AppText(
                dashboardController.userProfile.value?["email"] ?? "No Email",
                size: 14,
                color: Get.isDarkMode ? Colors.white54 : Colors.black54,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
