import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

Widget AppText(
  String text, {
  Color? color,
  double? size,
  double? height,
  FontWeight? weight,
  TextAlign? align,
  TextOverflow? overflow,
  int? maxLines,
  bool? underline,
  bool? lineThrough,
  bool? italic,
}) {
  return Text(
    text.tr,
    maxLines: maxLines,
    overflow: overflow,
    textAlign: align ?? TextAlign.start,
    style: GoogleFonts.ubuntu(
      decorationColor: color ?? AppColors.txtBlack,
      decoration: underline == true
          ? TextDecoration.underline
          : lineThrough == true
          ? TextDecoration.lineThrough
          : TextDecoration.none,
      height: height,
      color: color ?? (Get.isDarkMode ? Colors.white : AppColors.txtBlack),
      fontSize: size ?? 14,
      fontWeight: weight ?? FontWeight.w400,
      fontStyle: italic == true ? FontStyle.italic : FontStyle.normal,
    ),
  );
}
