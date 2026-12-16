import 'package:finance_ui/core/extensions/theme_extension.dart';
import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:finance_ui/core/styling/app_styles.dart';
import 'package:finance_ui/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChartScreen extends StatelessWidget {
  const ChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeightSpace(32),
          ChartHeader(),
          HeightSpace(40),
          Expanded(child: ChartWidget()),
        ],
      ),
    );
  }
}

class ChartHeader extends StatelessWidget {
  const ChartHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "Jan 28 - May 28, 2025",
          style: AppStyles.black16SemiBold.copyWith(color: context.textColor),
        ),
        const Spacer(),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          height: 38.h,
          decoration: BoxDecoration(
            color: context.isDark
                ? AppColors.primaryColor.withValues(alpha: 0.25)
                : const Color(0xffB9C4FF),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Monthly",
                style: AppStyles.black16SemiBold.copyWith(
                  color: context.textColor,
                ),
              ),
              Icon(Icons.arrow_drop_down_outlined, color: context.textColor),
            ],
          ),
        ),
      ],
    );
  }
}

class ChartWidget extends StatelessWidget {
  const ChartWidget({super.key});

  final List<double> values = const [8000, 6500, 4000, 3000, 5000];
  final List<String> months = const ["Jan", "Feb", "Mar", "Apr", "May"];

  static const int _levels = 5; // 0, 25%, 50%, 75%, 100%

  String _formatLabel(double value) {
    if (value == 0) return "0";
    final k = value / 1000;
    return k == k.roundToDouble()
        ? "${k.toInt()}K"
        : "${k.toStringAsFixed(1)}K";
  }

  @override
  Widget build(BuildContext context) {
    final double maxValue = values.reduce((a, b) => a > b ? a : b);
    final double chartHeight = 180.h;
    final double labelHeight = 16.h;
    final double axisWidth = 32.w;
    final gridColor = context.isDark
        ? AppColors.darkBorder
        : AppColors.borderColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: chartHeight + labelHeight,
          child: Stack(
            children: [
              /// Y axis labels + grid lines
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_levels, (i) {
                  final level = _levels - 1 - i; // الأعلى الأول
                  final value = maxValue * level / (_levels - 1);

                  return SizedBox(
                    height: labelHeight,
                    child: Row(
                      children: [
                        SizedBox(
                          width: axisWidth,
                          child: Text(
                            _formatLabel(value),
                            style: AppStyles.grey12Medium,
                          ),
                        ),
                        Expanded(child: Container(height: 1, color: gridColor)),
                      ],
                    ),
                  );
                }),
              ),

              /// Bars
              Positioned(
                left: axisWidth,
                right: 0,
                top: labelHeight / 2,
                height: chartHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(values.length, (index) {
                    final double barHeight =
                        (values[index] / maxValue) * chartHeight;

                    return Expanded(
                      child: Center(
                        child: Container(
                          width: 18.w,
                          height: barHeight,
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(8.r),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
        HeightSpace(8),

        /// Months
        Padding(
          padding: EdgeInsets.only(left: axisWidth),
          child: Row(
            children: months
                .map(
                  (m) => Expanded(
                    child: Center(
                      child: Text(m, style: AppStyles.grey12Medium),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
