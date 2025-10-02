// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:portfolio/helpers/app_colors.dart';
import 'package:portfolio/helpers/app_txt.dart';

class AppBtn extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final double width;
  final double height;
  final Color? bgColor;
  final double radius;
  final Color? fontColor;
  final Color borderColor;
  final double fontSize;
  final FontWeight fontWeight;
  final bool loading;
  final double iconSize;
  final IconData? icon;

  const AppBtn({
    super.key,
    required this.onPressed,
    required this.text,
    this.width = double.infinity,
    this.height = 50,
    this.bgColor,
    this.icon,
    this.radius = 8,
    this.fontColor,
    this.borderColor = Colors.transparent,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w500,
    this.loading = false,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    final defaultColor = const Color(0xFF30B8EF);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        width: width,
        height: height,
        child: ElevatedButton(
          onPressed: loading || onPressed == null ? () {} : onPressed,
          style: ElevatedButton.styleFrom(
            elevation: onPressed == null ? 0 : null,
            backgroundColor: onPressed == null
                ? AppColors.primary.withOpacity(0.5)
                : (bgColor ?? defaultColor),
            foregroundColor: fontColor ?? Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
              side: BorderSide(color: borderColor, width: 1.5),
            ),
            padding: EdgeInsets.zero,
          ),
          child: loading
              ? SizedBox(
                  width: 25,
                  height: 25,
                  child: CircularProgressIndicator.adaptive(
                    strokeWidth: 2,
                    backgroundColor: AppColors.primary,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.txtBlack,
                    ),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    icon == null
                        ? SizedBox()
                        : Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Icon(
                              icon,
                              size: iconSize,
                              color:
                                  fontColor ??
                                  (onPressed == null
                                      ? Colors.black
                                      : Colors.white),
                            ),
                          ),
                    AppText(
                      text,
                      color:
                          fontColor ??
                          (onPressed == null ? Colors.black : Colors.white),
                      size: fontSize,
                      weight: fontWeight,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
