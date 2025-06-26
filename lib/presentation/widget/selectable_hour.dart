import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class SelectableHour extends StatelessWidget {
  final String time;
  final bool isSelected;
  final bool available;
  final VoidCallback? onTap;

  const SelectableHour({
    super.key,
    required this.time,
    required this.isSelected,
    required this.available,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: available ? onTap : null,
      child: Container(
        height: 36.h,
        width: 92.w,
        decoration: BoxDecoration(
          color: !available
              ? AppColors.red
              : isSelected
                  ? AppColors.darkGreen
                  : AppColors.brightWhite,
          borderRadius: BorderRadius.circular(44.r),
        ),
        alignment: Alignment.center,
        child: Text(
          time,
          style: AppTextStyles.language(context).copyWith(
            color: !available
                ? AppColors.brightWhite
                : isSelected
                    ? AppColors.brightWhite
                    : AppColors.darkGray,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
