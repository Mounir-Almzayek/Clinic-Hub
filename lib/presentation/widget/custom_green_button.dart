import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../app/styles/app_colors.dart';
import '../../app/styles/app_text_styles.dart';

class CustomGreenButton extends StatelessWidget {
  final void Function()? onTap;
  final bool isLoading;
  final bool disabled;
  final String buttonText;

  const CustomGreenButton({
    super.key,
    required this.onTap,
    required this.isLoading,
    required this.buttonText,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (disabled) return;
        onTap?.call();
      },
      child: Container(
        decoration: BoxDecoration(
          color: disabled
              ? AppColors.darkGreen.withValues(alpha: 0.5)
              : AppColors.darkGreen,
          borderRadius: BorderRadius.circular(14.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 15.h),
        child: Center(
          child: isLoading
              ? CircularProgressIndicator(color: AppColors.brightWhite)
              : Text(
                  buttonText,
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    decoration: TextDecoration.none,
                  ),
                ),
        ),
      ),
    );
  }
}
