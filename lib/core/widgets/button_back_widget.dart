import 'package:finance_ui/core/extensions/theme_extension.dart';
import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ButtonBackWidget extends StatelessWidget {
  const ButtonBackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16.r);

    return Align(
      alignment: Alignment.centerLeft,
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: () => GoRouter.of(context).pop(),
          child: Container(
            width: 41.w,
            height: 41.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(
                color: context.isDark
                    ? AppColors.darkBorder
                    : const Color(0xffE8ECF4),
              ),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18.w,
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
