import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unifaq/Core/theming/colors.dart';

class TextStyles {
  static TextStyle font24Black700Weight() {
    return TextStyle(
      fontSize: 24.sp,
      fontWeight: FontWeight.w700,
      color: Colors.black,
    );
  }

  static TextStyle font32BlueBoldWeight() {
    return TextStyle(
      fontSize: 32.sp,
      fontWeight: FontWeight.bold,
      color: PrimaryColors.mainblue,
    );
  }

  static TextStyle font24BlueBoldWeight() {
    return TextStyle(
      fontSize: 24.sp,
      fontWeight: FontWeight.bold,
      color: PrimaryColors.mainblue,
    );
  }

  static TextStyle font13GrayRegular() {
    return TextStyle(
      fontSize: 13.sp,
      fontWeight: FontWeight.w400,
      color: greyColors.grey60,
    );
  }

  static TextStyle font14LightGrayRegular() {
    return TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      color: greyColors.grey40,
    );
  }

  static TextStyle font14DarkBlueRegular() {
    return TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      color: PrimaryColors.darkblue,
    );
  }

  static TextStyle font16WhiteSemiBold() {
    return TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    );
  }
  static TextStyle font18WhiteSemiBold() {
    return TextStyle(
      fontSize: 18.sp,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    );
  }
}
