import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:twyned_app/app/helpers/constants/app_colors.dart';

class CustomButtons {
  static Widget primaryButton({
    required String text,
    required VoidCallback onPressed,
    double? width,
    double? height,
    Color? backgroundColor,
    Color? textColor,
    double? fontSize,
    FontWeight? fontWeight,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 48.h,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.primary,
          borderRadius: BorderRadius.circular(10.r), // softer round edges
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontSize: fontSize ?? 16.sp,
            fontFamily: 'Lato',
            fontWeight: fontWeight ?? FontWeight.w500,
            color: textColor ?? Colors.white,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}
