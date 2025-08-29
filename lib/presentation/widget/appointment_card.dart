import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';

String formatTimeWithoutSeconds(String time) {
  try {
    if (time.isEmpty) return '';

    if (time.contains(':')) {
      final parts = time.split(':');
      if (parts.length >= 2) {
        final hour = parts[0].padLeft(2, '0');
        final minute = parts[1].padLeft(2, '0');
        return '$hour:$minute';
      }
    }
    return time;
  } catch (e) {
    return time;
  }
}

class AppointmentCard extends StatelessWidget {
  final String name;
  final String date;
  final String startTime;
  final bool? paid;
  final VoidCallback? onTap;

  const AppointmentCard({
    super.key,
    required this.name,
    required this.date,
    required this.startTime,
    this.paid,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final appLocalizations = S.of(context);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
              spreadRadius: 0,
            ),
          ],
          color: AppColors.brightWhite,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.lightGray.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: AppColors.darkGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: SvgPicture.asset(
                'assets/tabler_report-medical.svg',
                height: 24.h,
                width: 24.w,
                colorFilter: ColorFilter.mode(
                  AppColors.darkGreen,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.language(context).copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (paid != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      paid! ? appLocalizations.paid : appLocalizations.unpaid,
                      style: AppTextStyles.language(context).copyWith(
                        fontSize: 10.sp,
                        color: paid! ? AppColors.darkGreen : AppColors.red,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.darkGreen.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: AppColors.darkGreen.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.calendar_today_rounded,
                              size: 14.sp,
                              color: AppColors.darkGreen,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              date,
                              style: AppTextStyles.language(context).copyWith(
                                fontSize: 12.sp,
                                color: AppColors.darkGreen,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.dark.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: AppColors.dark.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 14.sp,
                              color: AppColors.dark,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              formatTimeWithoutSeconds(startTime),
                              style: AppTextStyles.language(context).copyWith(
                                fontSize: 12.sp,
                                color: AppColors.dark,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (onTap != null) ...[
              SizedBox(width: 12.w),
              Icon(
                isRtl
                    ? Icons.keyboard_arrow_left_rounded
                    : Icons.keyboard_arrow_right_rounded,
                color: AppColors.mediumGray,
                size: 24.sp,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
