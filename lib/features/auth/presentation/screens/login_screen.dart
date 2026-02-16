import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hyper_pro/core/constants/app_colors.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';
import 'package:hyper_pro/core/constants/app_sizes.dart';
import 'package:hyper_pro/routes/route_names.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final List<String> _pin = ['', '', '', ''];
  int _currentIndex = 0;

  void _onNumberPressed(String number) {
    if (_currentIndex < 4) {
      setState(() {
        _pin[_currentIndex] = number;
        _currentIndex++;
      });

      if (_currentIndex == 4) {
        _verifyPin();
      }
    }
  }

  void _onBackspacePressed() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
        _pin[_currentIndex] = '';
      });
    }
  }

  void _verifyPin() {
    final enteredPin = _pin.join();
    
    // TODO: Implement actual PIN verification with database
    // For now, accept 1234 as the default PIN
    if (enteredPin == '1234') {
      context.go(RouteNames.pos);
    } else {
      _showError();
      _resetPin();
    }
  }

  void _resetPin() {
    setState(() {
      _pin.fillRange(0, 4, '');
      _currentIndex = 0;
    });
  }

  void _showError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppStrings.wrongPin,
          style: TextStyle(
            fontFamily: 'GeezaPro',
            fontSize: 14.sp,
          ),
        ),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(16.w),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              
              // Welcome Text
              Text(
                AppStrings.welcomeBack,
                style: TextStyle(
                  fontFamily: 'GeezaPro',
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              
              SizedBox(height: 8.h),
              
              Text(
                AppStrings.enterPin,
                style: TextStyle(
                  fontFamily: 'GeezaPro',
                  fontSize: 16.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              
              SizedBox(height: 48.h),
              
              // PIN Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  4,
                  (index) => Container(
                    width: 16.w,
                    height: 16.w,
                    margin: EdgeInsets.symmetric(horizontal: 8.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _pin[index].isNotEmpty
                          ? AppColors.primary
                          : AppColors.glassBorder,
                      boxShadow: _pin[index].isNotEmpty
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.5),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Numpad
              _buildNumpad(),
              
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumpad() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.w),
      child: Column(
        children: [
          // Row 1-3
          _buildNumpadRow(['1', '2', '3']),
          SizedBox(height: 16.h),
          
          // Row 4-6
          _buildNumpadRow(['4', '5', '6']),
          SizedBox(height: 16.h),
          
          // Row 7-9
          _buildNumpadRow(['7', '8', '9']),
          SizedBox(height: 16.h),
          
          // Row 0 and backspace
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(width: 70.w), // Spacer
              _buildNumpadButton('0'),
              _buildBackspaceButton(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNumpadRow(List<String> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers.map((number) => _buildNumpadButton(number)).toList(),
    );
  }

  Widget _buildNumpadButton(String number) {
    return GestureDetector(
      onTap: () => _onNumberPressed(number),
      child: Container(
        width: 70.w,
        height: 70.w,
        decoration: BoxDecoration(
          gradient: AppColors.glassGradient,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.glassBorder,
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Center(
              child: Text(
                number,
                style: TextStyle(
                  fontFamily: 'GeezaPro',
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceButton() {
    return GestureDetector(
      onTap: _onBackspacePressed,
      child: Container(
        width: 70.w,
        height: 70.w,
        decoration: BoxDecoration(
          gradient: AppColors.glassGradient,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.glassBorder,
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Icon(
              Icons.backspace_outlined,
              color: AppColors.textPrimary,
              size: 24.sp,
            ),
          ),
        ),
      ),
    );
  }
}
