import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class CirculeContainer extends StatelessWidget {
  final double percentage;
  final double offsetX;
  final double offsetY;
  const CirculeContainer({
    super.key,
    required this.percentage,
    required this.offsetX,
    required this.offsetY,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.h,
      width: 60.w,
      decoration: BoxDecoration(
        color: AppColors.brightWhite,
        borderRadius: BorderRadius.all(Radius.circular(60.r)),
        boxShadow: [
          BoxShadow(
            color: AppColors.lightGray,
            offset: Offset(offsetX, offsetY),
            spreadRadius: 1,
            blurRadius: 10,
          )
        ],
      ),
      child: Center(
        child: Text(
          "${(percentage * 100).round()}%",
          style: AppTextStyles.language(context).copyWith(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
