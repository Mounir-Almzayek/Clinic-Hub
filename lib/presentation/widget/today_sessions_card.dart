import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';

class TodaySessionsCard extends StatelessWidget {
  final int totalSessions;
  final int completedSessions;

  const TodaySessionsCard({
    Key? key,
    required this.totalSessions,
    required this.completedSessions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int remainingSessions = totalSessions - completedSessions;
    final double progress =
        totalSessions > 0 ? completedSessions / totalSessions : 0;
    final appLocalizations = S.of(context);

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.brightWhite,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                appLocalizations.todaySessions,
                style: AppTextStyles.language(context).copyWith(
                  color: AppColors.dark,
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w500,
                  height: 1.65,
                ),
              ),
              Text(
                '$completedSessions/$totalSessions',
                style: AppTextStyles.language(context).copyWith(
                  color: AppColors.mediumGray,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  height: 1.68,
                ),
              ),
            ],
          ),
          SizedBox(height: 30.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.check_circle_outline,
                      size: 16.w, color: AppColors.dark),
                  SizedBox(width: 8.w),
                  Text(
                    '${appLocalizations.completed}: $completedSessions',
                    style: AppTextStyles.language(context).copyWith(
                      color: AppColors.dark,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.68,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time, size: 16.w, color: AppColors.dark),
                  SizedBox(width: 8.w),
                  Text(
                    '${appLocalizations.remaining}: $remainingSessions',
                    style: AppTextStyles.language(context).copyWith(
                      color: AppColors.dark,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.68,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 16.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(9999.r),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8.h,
              backgroundColor: AppColors.background,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.darkGreen),
            ),
          ),
        ],
      ),
    );
  }
}
