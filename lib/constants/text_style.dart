import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyle {
  static TextStyle textStyle = TextStyle(
    color: Colors.white,
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    fontFamily: 'Urbanist',
  );
  static TextStyle textStyle2 = TextStyle(
    color: AppColors.primary,
    fontSize: 30.sp,
    fontWeight: FontWeight.w400,
    fontFamily: 'Urbanist',
  );
    static TextStyle textStyle4= TextStyle(
    color: AppColors.primary,
    fontSize: 15.sp,
    fontWeight: FontWeight.bold,
    fontFamily: 'Urbanist',
  );
  static TextStyle textStyle3 = TextStyle(
    color: AppColors.black,
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: 'Urbanist',
  );
  static TextStyle textStyle5 = TextStyle(
    color: AppColors.secondary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: 'Urbanist',
  );
}