import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class ProfileLoader extends StatelessWidget {
  const ProfileLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Shimmer.fromColors(
            period: Duration(milliseconds: 300),
            baseColor: AppColors.grayScale,
            highlightColor: AppColors.txtBlack,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(radius: 35),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 15,
                          width: 100,
                          color: AppColors.grayScale,
                        ),
                        SizedBox(height: 5),
                        Container(
                          height: 12,
                          width: 150,
                          color: AppColors.grayScale,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  height: 30,
                  width: Get.width,
                  color: AppColors.grayScale,
                ),
                SizedBox(height: 10),
                Container(height: 12, width: 150, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: 50, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: 200, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: Get.width, color: Colors.black),
              ],
            ),
          ),
        ),
        Container(height: 20, width: Get.width, color: Colors.black),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Shimmer.fromColors(
            period: Duration(milliseconds: 300),
            baseColor: AppColors.grayScale,
            highlightColor: AppColors.txtBlack,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 12, width: 150, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: 50, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: 200, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: Get.width, color: Colors.black),
              ],
            ),
          ),
        ),
        Container(height: 20, width: Get.width, color: Colors.black),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Shimmer.fromColors(
            period: Duration(milliseconds: 300),
            baseColor: AppColors.grayScale,
            highlightColor: AppColors.txtBlack,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 12, width: 150, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: 50, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: 200, color: AppColors.grayScale),
                SizedBox(height: 10),
                Container(height: 12, width: Get.width, color: Colors.black),
              ],
            ),
          ),
        ),
        Container(height: 20, width: Get.width, color: Colors.black),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Shimmer.fromColors(
            period: Duration(milliseconds: 300),
            baseColor: AppColors.grayScale,
            highlightColor: AppColors.txtBlack,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  4,
                  (i) => Container(
                    margin: EdgeInsets.only(right: 10),
                    height: 100,
                    width: Get.width / 1.75,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
