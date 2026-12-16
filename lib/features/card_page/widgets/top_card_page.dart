import 'package:finance_ui/core/extensions/theme_extension.dart';
import 'package:finance_ui/core/styling/app_styles.dart';
import 'package:finance_ui/features/main_screen/widgets/back_buttom_black_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopCardPage extends StatelessWidget {
  final String title;
  const TopCardPage({super.key, this.title = "All Cards"});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        BackButtomBlackWidget(),
        Text(
          title,
          style: AppStyles.black15Bold.copyWith(
            fontSize: 18.sp,
            color: context.textColor,
          ),
        ),
        Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: context.borderColor, width: 1.w),
          ),
          child: Icon(Icons.more_horiz, color: context.textColor),
        ),
      ],
    );
  }
}
