import 'package:finance_ui/core/extensions/theme_extension.dart';
import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:finance_ui/core/styling/app_styles.dart';
import 'package:finance_ui/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomItems extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String subTitle;
  const CustomItems({
    super.key,
    required this.iconData,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Container(
      height: 150.h,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : null,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : const Color(0xffE3E9ED),
          width: 1.sp,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.primaryColor.withValues(alpha: 0.15)
                  : const Color(0xffECF1F6),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(iconData, color: AppColors.primaryColor),
          ),
          HeightSpace(12),
          Text(
            title,
            style: AppStyles.black15Bold.copyWith(color: context.textColor),
          ),
          HeightSpace(8),
          Text(subTitle, style: AppStyles.grey15W500),
        ],
      ),
    );
  }
}
