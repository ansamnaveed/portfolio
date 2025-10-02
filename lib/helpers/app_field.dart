// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'app_colors.dart';

class AppField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hint;
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final GestureTapCallback? onTap;
  final TextInputAction? textInputAction;
  final double radius;
  final bool isPassword;
  final bool bordered;
  final bool filled;
  final bool readOnly;
  final int? maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final double verticalPadding;
  final IconData? suffixIcon;
  final FocusNode? focusNode;
  final Color? prefixColor;
  final Color? fillColor;
  final FontWeight? hintFontWeight;
  final double? hintFontSize;
  final double? fontSize;
  final Color? hintColor;
  final void Function()? onSuffixTap;
  const AppField({
    super.key,
    this.onTap,
    this.controller,
    this.hint,
    this.hintFontWeight,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.prefixColor,
    this.inputFormatters,
    this.textInputAction,
    this.onFieldSubmitted,
    this.radius = 8,
    this.maxLines = 1,
    this.verticalPadding = 16,
    this.hintFontSize = 14.0,
    this.fillColor,
    this.focusNode,
    this.prefixIcon,
    this.isPassword = false,
    this.filled = false,
    this.bordered = true,
    this.readOnly = false,
    this.suffixIcon,
    this.onSuffixTap,
    this.hintColor,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: TextFormField(
        obscureText: isPassword,
        onTap: onTap,
        readOnly: readOnly,
        showCursor: !readOnly,
        maxLines: maxLines,
        focusNode: focusNode,
        inputFormatters: inputFormatters,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        keyboardType: keyboardType ?? TextInputType.text,
        textInputAction: textInputAction ?? TextInputAction.next,
        onChanged: onChanged,
        onFieldSubmitted: onFieldSubmitted,
        validator: validator,
        cursorColor: AppColors.primary,
        cursorErrorColor: Colors.red,
        cursorHeight: 15,
        controller: controller,
        style: TextStyle(
          fontSize: fontSize ?? 14,
          fontWeight: FontWeight.w500,
          color: Get.isDarkMode ? Colors.white : AppColors.txtBlack,
        ),
        decoration: InputDecoration(
          fillColor: filled ? fillColor ?? AppColors.lightGrey : null,
          filled: filled,
          prefixIconConstraints: prefixIcon == null
              ? null
              : BoxConstraints(minWidth: 0, minHeight: 0),
          prefixIcon: prefixIcon == null
              ? null
              : Padding(
                  padding: EdgeInsets.only(left: 16, right: 5),
                  child: Icon(
                    prefixIcon!,
                    size: 20,
                    color: prefixColor ?? Colors.white,
                  ),
                ),
          suffixIconConstraints: suffixIcon == null
              ? null
              : BoxConstraints(minWidth: 0, minHeight: 0),
          suffixIcon: suffixIcon == null
              ? null
              : Padding(
                  padding: EdgeInsets.only(left: 5, right: 16),
                  child: GestureDetector(
                    onTap: onSuffixTap,
                    child: Icon(
                      suffixIcon,
                      color: Color.fromRGBO(134, 151, 172, 1),
                      size: 20,
                    ),
                  ),
                ),
          hintText: hint?.tr,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(color: AppColors.grayScale, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(
              color: bordered ? AppColors.primary : Colors.transparent,
              width: 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(
              color: bordered ? AppColors.grayScale : Colors.transparent,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(
              color: bordered ? Colors.red : Colors.transparent,
              width: 1,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(
              color: bordered ? Colors.red : Colors.transparent,
              width: 1,
            ),
          ),
          contentPadding: EdgeInsets.symmetric(
            vertical: verticalPadding,
            horizontal: 18,
          ),
          hintStyle: TextStyle(
            fontSize: hintFontSize ?? 14,
            fontWeight: hintFontWeight ?? FontWeight.w700,
            fontFamily: "brittiSans",
            color: hintColor ?? Color(0xFF9E9E9E),
          ),
        ),
      ),
    );
  }
}
