import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hyper_pro/core/constants/app_colors.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';
import 'package:hyper_pro/core/constants/app_sizes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settings)),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: ListView(
          padding: EdgeInsets.all(AppSizes.space16.w),
          children: [
            SizedBox(height: AppSizes.space16.h),
            Center(
              child: Text(
                AppStrings.developedBy,
                style: TextStyle(
                  fontFamily: 'GeezaPro',
                  fontSize: 14.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
