
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class SelectableHour extends StatelessWidget {
  final DateTime time;
  final bool isSelected;
  final VoidCallback onTap;

  const SelectableHour({
    super.key,
    required this.time,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final formatted = DateFormat.jm(Localizations.localeOf(context).languageCode).format(time); 

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36.h,
        width: 92.w,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.darkGreen : AppColors.brightWhite,
          borderRadius: BorderRadius.circular(44.r),
        ),
        alignment: Alignment.center,
        child: Text(
          formatted,
          style: AppTextStyles.language(context).copyWith(
            color: isSelected ? AppColors.brightWhite : AppColors.darkGray,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
