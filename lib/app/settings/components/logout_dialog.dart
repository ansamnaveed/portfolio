import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome_icons.dart';
import 'package:get/get.dart';
import 'package:portfolio/helpers/app_btn.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_txt.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(FontAwesome.question_circle_o, size: 72),
            SizedBox(height: 24),
            AppText("Are you sure", size: 18, weight: FontWeight.w600),
            SizedBox(height: 4),
            AppText(
              "Do you want to log out of your account?",
              color: AppColors.grayScale,
              align: TextAlign.center,
            ),
            SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: AppBtn(
                    onPressed: () async {},
                    text: "Log Out",
                    height: 46,
                    borderColor: Colors.red,
                    bgColor: Theme.of(context).scaffoldBackgroundColor,
                    fontColor: Colors.red,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: AppBtn(
                    onPressed: () {
                      Get.back();
                    },
                    text: "cancel",
                    height: 46,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DeleteDialog extends StatelessWidget {
  final void Function()? confirm;
  final String message;
  DeleteDialog({
    super.key,
    required this.confirm,
    this.message = "do_you_want_to_delete_your_account",
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(FontAwesome.question_circle_o),
            SizedBox(height: 24),
            AppText("are_you_sure", size: 18, weight: FontWeight.w600),
            SizedBox(height: 4),
            AppText(
              message,
              color: AppColors.grayScale,
              align: TextAlign.center,
            ),
            SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: AppBtn(
                    onPressed: confirm,
                    text: "delete",
                    height: 46,
                    borderColor: Colors.red,
                    bgColor: Theme.of(context).scaffoldBackgroundColor,
                    fontColor: Colors.red,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: AppBtn(
                    onPressed: () {
                      Get.back();
                    },
                    text: "cancel",
                    height: 46,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
