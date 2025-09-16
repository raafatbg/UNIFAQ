import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unifaq/Core/theming/colors.dart';
import 'package:unifaq/Core/theming/style.dart';

class AppTextFormField extends StatelessWidget {
  final EdgeInsetsGeometry? contantPadding;
  final String? hintText;
  final Widget? suffixIcon;
  final bool isobscureText;
  final TextStyle? hintStyle;
  final TextStyle? inputTextStyle;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  const AppTextFormField({
    super.key,
    this.contantPadding,
    this.hintText,
    this.suffixIcon,
    required this.isobscureText,
    this.hintStyle,
    this.inputTextStyle,
    this.focusedBorder,
    this.enabledBorder,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 20.0.w,
          vertical: 18.0.h,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide(color: PrimaryColors.mainblue, width: 1.3),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide(color: greyColors.grey60, width: 1.3),
        ),
        hintStyle: TextStyles.font14LightGrayRegular(),
        hintText: hintText,
        suffixIcon: suffixIcon,
      ),
      obscureText: isobscureText,
      style: inputTextStyle ?? TextStyles.font14DarkBlueRegular(),
    );
  }
}
