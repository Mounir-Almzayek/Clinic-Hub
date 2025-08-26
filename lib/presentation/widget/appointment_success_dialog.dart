import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';

class AppointmentSuccessDialog extends StatelessWidget {
  final String doctorName;
  final String date;
  final String startTime;
  final String endTime;
  final String sessionCost;
  final VoidCallback onDone;

  const AppointmentSuccessDialog(
      {super.key,
      required this.doctorName,
      required this.date,
      required this.startTime,
      required this.endTime,
      required this.onDone,
      required this.sessionCost});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/confirm_icon.svg',
              width: 131.w,
              height: 131.h,
            ),
            SizedBox(height: 16.h),
            Text(
              appLocalizations.congratulations,
              style: AppTextStyles.language(context).copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              appLocalizations.appointmentConfirmedRange(
                  doctorName, date, startTime, endTime, sessionCost),
              textAlign: TextAlign.center,
              style: AppTextStyles.language(context).copyWith(
                fontSize: 14.sp,
                color: AppColors.mediumGray,
              ),
            ),
            SizedBox(height: 50.h),
            ElevatedButton(
              onPressed: onDone,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.dark,
                minimumSize: Size(220.w, 48.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50.r),
                ),
              ),
              child: Text(
                appLocalizations.done,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
