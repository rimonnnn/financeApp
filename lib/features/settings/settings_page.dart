import 'package:finance_ui/core/provider/theme_provider.dart';
import 'package:finance_ui/core/routing/app_routes.dart';
import 'package:finance_ui/core/styling/app_assets.dart';
import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:finance_ui/core/styling/app_styles.dart';
import 'package:finance_ui/core/widgets/spacing_widgets.dart';
import 'package:finance_ui/features/settings/widgets/settings_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.darkSurface : AppColors.whiteColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
          title: Text(
            "Logout",
            style: AppStyles.black15Bold.copyWith(
              fontSize: 18.sp,
              color: Theme.of(dialogContext).colorScheme.onSurface,
            ),
          ),
          content: Text(
            "Are you sure you want to logout?",
            style: AppStyles.grey12Medium.copyWith(fontSize: 14.sp),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                "Cancel",
                style: AppStyles.grey12Medium.copyWith(fontSize: 14.sp),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                "Logout",
                style: AppStyles.black15Bold.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.errorColor,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      // TODO: لو عايز تمسح بيانات المستخدم من AuthProvider، نادي الدالة هنا قبل go
      context.go(AppRoutes.loginScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeightSpace(16),
            Center(
              child: Text(
                "Settings",
                style: AppStyles.black15Bold.copyWith(
                  fontSize: 18.sp,
                  color: onSurface,
                ),
              ),
            ),
            HeightSpace(32),

            // Profile summary
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: isDark ? AppColors.darkBorder : AppColors.borderColor,
                  width: 1.w,
                ),
              ),
              child: Row(
                children: [
                  ClipOval(
                    child: Image.asset(
                      AppAssets.profileImage,
                      width: 56.w,
                      height: 56.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                  WidthSpace(14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Rimon Abdelmasih",
                          style: AppStyles.black15Bold.copyWith(color: onSurface),
                        ),
                        HeightSpace(4),
                        Text(
                          "rimonabdelmasih@gmail.com",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppStyles.grey12Medium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            HeightSpace(28),

            // Appearance
            Text("Appearance", style: AppStyles.grey12Medium),
            HeightSpace(10),
            SettingsTile(
              icon: isDark
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
              title: "Dark Mode",
              onTap: () => themeProvider.toggleTheme(!isDark),
              trailing: Switch(
                value: isDark,
                onChanged: themeProvider.toggleTheme,
                thumbColor: const WidgetStatePropertyAll(Colors.white),
                activeTrackColor: AppColors.primaryColor,
                inactiveTrackColor: AppColors.secondaryColor.withValues(alpha: 0.4),
                trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
              ),
            ),
            HeightSpace(28),

            // Account
            Text("Account", style: AppStyles.grey12Medium),
            HeightSpace(10),
            SettingsTile(
              icon: Icons.logout_rounded,
              title: "Logout",
              accentColor: AppColors.errorColor,
              onTap: () => _confirmLogout(context),
            ),
          ],
        ),
      ),
    );
  }
}