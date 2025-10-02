import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome_icons.dart';
import 'package:fluttericon/octicons_icons.dart';
import 'package:get/get.dart';
import 'package:portfolio/app/dashboard/views/explore/explore_view.dart';
import 'package:portfolio/app/dashboard/views/profile/profile_view.dart';
import 'package:portfolio/helpers/app_snack.dart';

class DashboardController extends GetxController {
  RxInt currentIndex = 3.obs;

  void changePage(int index) {
    currentIndex.value = index;
    update();
  }

  List<Map<String, dynamic>> get dashboard {
    return [
      {
        "name": "Dashboard",
        "description": "Overview of user activities",
        "icon": Icons.dashboard_rounded,
        "view": Container(),
      },
      {
        "name": "Inbox",
        "description": "Stay connected with important conversations",
        "icon": FontAwesome.chat,
        "view": Container(),
      },
      {
        "name": "Explore",
        "description": "Explore app features",
        "icon": Octicons.telescope,
        "view": ExploreView(),
      },
      {
        "name": "Profile",
        "description": "Your personal information",
        "icon": Octicons.person,
        "view": ProfileView(),
      },
    ];
  }

  onReady() {
    super.onReady();
    getUserProfile();
  }

  RxBool loading = false.obs;

  final auth = FirebaseAuth.instance;

  final firestore = FirebaseFirestore.instance;

  var userProfile = Rxn<Map<String, dynamic>>();

  Future<void> getUserProfile() async {
    final user = auth.currentUser;
    loading(true);
    final doc = await firestore.collection('users').doc(user?.uid).get();
    if (doc.exists) {
      loading(false);
      userProfile.value = doc.data();
    } else {
      showSnack("Please login again.");
    }
  }

  TextEditingController aboutController = TextEditingController();
  RxBool updatingAbout = false.obs;
  @override
  void dispose() {
    aboutController.dispose();
    super.dispose();
  }
}
