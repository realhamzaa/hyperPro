import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hyper_pro/core/constants/app_colors.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';
import 'package:hyper_pro/core/constants/app_sizes.dart';

class POSScreen extends StatelessWidget {
  const POSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.pos),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () {
              // TODO: Implement barcode scanner
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(AppSizes.space16.w),
            child: Row(
              children: [
                // Products Grid (Left Side)
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      // Search Bar
                      Container(
                        decoration: BoxDecoration(
                          gradient: AppColors.glassGradient,
                          borderRadius: BorderRadius.circular(AppSizes.radius16.r),
                          border: Border.all(
                            color: AppColors.glassBorder,
                            width: 1,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(AppSizes.radius16.r),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: TextField(
                              style: TextStyle(
                                fontFamily: 'GeezaPro',
                                color: AppColors.textPrimary,
                                fontSize: 14.sp,
                              ),
                              decoration: InputDecoration(
                                hintText: AppStrings.searchProducts,
                                hintStyle: TextStyle(
                                  fontFamily: 'GeezaPro',
                                  color: AppColors.textTertiary,
                                  fontSize: 14.sp,
                                ),
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: AppColors.textSecondary,
                                  size: 20.sp,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: AppSizes.space16.w,
                                  vertical: AppSizes.space16.h,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      
                      SizedBox(height: AppSizes.space16.h),
                      
                      // Products Grid
                      Expanded(
                        child: Center(
                          child: Text(
                            'قائمة المنتجات ستظهر هنا',
                            style: TextStyle(
                              fontFamily: 'GeezaPro',
                              fontSize: 16.sp,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(width: AppSizes.space16.w),
                
                // Cart (Right Side)
                Expanded(
                  flex: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: AppColors.glassGradient,
                      borderRadius: BorderRadius.circular(AppSizes.radius20.r),
                      border: Border.all(
                        color: AppColors.glassBorder,
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppSizes.radius20.r),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(AppSizes.space16.w),
                              child: Text(
                                AppStrings.cart,
                                style: TextStyle(
                                  fontFamily: 'GeezaPro',
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            
                            const Divider(color: AppColors.glassBorder, height: 1),
                            
                            Expanded(
                              child: Center(
                                child: Text(
                                  AppStrings.emptyCart,
                                  style: TextStyle(
                                    fontFamily: 'GeezaPro',
                                    fontSize: 14.sp,
                                    color: AppColors.textTertiary,
                                  ),
                                ),
                              ),
                            ),
                            
                            // Checkout Button
                            Padding(
                              padding: EdgeInsets.all(AppSizes.space16.w),
                              child: ElevatedButton(
                                onPressed: () {
                                  // TODO: Implement checkout
                                },
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size(double.infinity, 48.h),
                                ),
                                child: Text(
                                  AppStrings.checkout,
                                  style: TextStyle(
                                    fontFamily: 'GeezaPro',
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
