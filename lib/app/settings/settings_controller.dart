import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome_icons.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/settings/components/logout_dialog.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_snack.dart';
import 'package:portfolio/routes/routes.dart';

class SettingsController extends GetxController {
  final auth = FirebaseAuth.instance;
  logout() {
    auth.signOut().whenComplete(() {
      Get.offAllNamed(AppRoutes.signin);
      showSnack("Logged out successfully.", isSuccess: true);
    });
  }

  Future<void> deleteCurrentUser() async {
    try {
      User? user = auth.currentUser;

      if (user != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .delete();

        await user.delete();

        Get.offAllNamed(AppRoutes.signin);
        showSnack("User account deleted successfully.", isSuccess: true);
      } else {
        showSnack("Invalid user, please login again.");
        debugPrint("❌ No user is currently signed in.");
      }
    } on FirebaseAuthException catch (e) {
      showSnack("Error deleting user, Please try again.");
      if (e.code == 'requires-recent-login') {
        debugPrint("⚠️ User must re-authenticate before deletion.");
      } else {
        debugPrint("❌ FirebaseAuthException: ${e.message}");
      }
    } catch (e) {
      showSnack("Error deleting user, Please try again.");
      debugPrint("❌ Error deleting user: $e");
    }
  }

  List settings = [
    {
      "name": "Account",
      "data": [
        {
          "title": "Change Password",
          "subtitle": "Secure Your Account by Updating Your Password",
          "icon": FontAwesome.lock_open_alt,
          "color": AppColors.primary,
          "onTap": () {
            Get.dialog(LogoutDialog());
          },
        },
        {
          "title": "Log Out",
          "subtitle": "Sign out of your account securely",
          "icon": FontAwesome.logout,
          "color": AppColors.primary,
          "onTap": () {
            Get.dialog(LogoutDialog());
          },
        },
        {
          "title": "Delete Account",
          "subtitle": "Permanently remove your account and data",
          "icon": FontAwesome.trash_empty,
          "color": Colors.red,
          "onTap": () {
            Get.dialog(LogoutDialog());
          },
        },
      ],
    },
  ];
}
