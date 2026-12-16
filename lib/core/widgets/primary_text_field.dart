import 'package:finance_ui/core/extensions/theme_extension.dart';
import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:finance_ui/core/styling/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryTextField extends StatelessWidget {
  final String? hintText;
  final bool? isPassword;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  const PrimaryTextField({
    super.key,
    this.hintText,
    this.isPassword,
    this.suffixIcon,
    this.controller,
    this.validator,
  });

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: color, width: 1.sp),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final borderColor = isDark ? AppColors.darkBorder : const Color(0xffE8ECF4);
    final fillColor = isDark ? AppColors.darkSurface : const Color(0xffF7F8F9);

    return SizedBox(
      width: 331.w,
      child: TextFormField(
        controller: controller,
        validator: validator,
        cursorColor: AppColors.primaryColor,
        obscureText: isPassword ?? false,
        style: TextStyle(
          fontFamily: AppFonts.appFonts,
          color: context.textColor,
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: fillColor,
          contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 12),
          hintText: hintText ?? "",
          hintStyle: TextStyle(
            fontFamily: AppFonts.appFonts,
            color: const Color(0xff8391A1),
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          border: _border(borderColor),
          enabledBorder: _border(borderColor),
          focusedBorder: _border(AppColors.primaryColor),
          errorBorder: _border(AppColors.errorColor),
          focusedErrorBorder: _border(AppColors.errorColor),
          errorStyle: TextStyle(
            fontFamily: AppFonts.appFonts,
            color: AppColors.errorColor,
            fontSize: 12.sp,
          ),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
