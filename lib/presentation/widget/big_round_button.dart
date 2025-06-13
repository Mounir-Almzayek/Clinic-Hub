import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class BigRoundButton extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback? onTap;

  const BigRoundButton({
    Key? key,
    required this.iconPath,
    required this.label,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 161.w,
            height: 161.h,
            decoration: const BoxDecoration(
              color: AppColors.darkGreen,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 109.w,
                height: 109.h,
                padding: EdgeInsets.all(16.r),
                decoration: const BoxDecoration(
                  color: AppColors.brightWhite,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  iconPath,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          width: 213.w,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.language(context).copyWith(
              color: AppColors.dark,
              fontSize: 20.sp,
              fontWeight: FontWeight.w300,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
