import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/dashboard/dashboard_controller.dart';
import 'package:portfolio/helpers/app_btn.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_field.dart';
import 'package:portfolio/helpers/app_txt.dart';

class AboutSheet extends StatelessWidget {
  AboutSheet({super.key});

  final DashboardController controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText("Edit About", size: 18, weight: FontWeight.bold),
                AppText(
                  "You can write about your years of experience, industry, or skills. People also talk about their achievements or previous job experiences.",
                  size: 12,
                  color: AppColors.grayScale,
                ),
                SizedBox(height: 8),
                AppField(
                  maxLines: null,
                  onChanged: (v) {
                    controller.update();
                  },
                  hint: "Write something about you",
                  controller: controller.aboutController,
                ),
                SizedBox(height: 16),
                AppBtn(
                  onPressed: () {},
                  text: "Get AI Suggestions",
                  height: 40,
                  fontSize: 14,
                  iconSize: 16,
                  borderColor: AppColors.primary,
                  bgColor: Theme.of(context).scaffoldBackgroundColor,
                  fontColor: AppColors.primary,
                  icon: Icons.assistant_outlined,
                ),
                SizedBox(height: 8),
                Obx(
                  () => AppBtn(
                    loading: controller.updatingAbout.isTrue,
                    onPressed: controller.aboutController.text.isEmpty
                        ? null
                        : () {
                            Navigator.pop(context);
                          },
                    text: "Save",
                    height: 40,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
