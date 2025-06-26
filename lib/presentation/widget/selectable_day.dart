import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class SelectableDay extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final bool isAvailable;
  final VoidCallback? onTap;

  const SelectableDay({
    super.key,
    required this.date,
    required this.isSelected,
    required this.isAvailable,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final dayName = DateFormat.E(locale).format(date);

    return GestureDetector(
      onTap: isAvailable ? onTap : null,
      child: Container(
        width: 48.w,
        height: 48.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: !isAvailable
              ? AppColors.red
              : isSelected
                  ? AppColors.darkGreen
                  : AppColors.brightWhite,
        ),
        alignment: Alignment.center,
        child: Text(
          '${date.day}\n$dayName',
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style: AppTextStyles.language(context).copyWith(
            color: !isAvailable
                ? AppColors.brightWhite
                : isSelected
                    ? AppColors.brightWhite
                    : AppColors.darkGray,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
