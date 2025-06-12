import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'delete_confirmation_dialog.dart';

class AppointmentCard extends StatelessWidget {
  final String name;
  final String date;
  final VoidCallback onDismissed;

  const AppointmentCard({
    super.key,
    required this.name,
    required this.date,
    required this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(name + date),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        showDialog(
          context: context,
          builder: (context) => DeleteConfirmationDialog(
            onConfirm: () {
              // setState(() {
              //   appointments.removeAt(index);
              // });
            },
          ),
        );
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: AppColors.red,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: SvgPicture.asset(
          'assets/trash-2.svg',
          width: 24.w,
          height: 24.h,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.brightWhite,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              'assets/tabler_report-medical.svg',
              height: 24.h,
              width: 24.w,
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  date,
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 14.sp,
                    color: AppColors.mediumGray,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}