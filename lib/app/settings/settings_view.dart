import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:portfolio/app/dashboard/views/explore/components/explore_tile.dart';
import 'package:portfolio/app/settings/settings_controller.dart';
import 'package:portfolio/helpers/app_txt.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: AppText("Settings", size: 16, weight: FontWeight.bold),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...List.generate(
                controller.settings.length,
                (i) => Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      controller.settings[i]["name"],
                      weight: FontWeight.bold,
                    ),
                    ...List.generate(
                      controller.settings[i]["data"].length,
                      (j) => ExploreTile(
                        title: controller.settings[i]["data"][j]["title"],
                        subtitle: controller.settings[i]["data"][j]["subtitle"],
                        iconColor: controller.settings[i]["data"][j]["color"],
                        icon: controller.settings[i]["data"][j]["icon"],
                        onTap: controller.settings[i]["data"][j]["onTap"],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
