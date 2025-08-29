import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/data/models/medicine_response.dart';

import '../../generated/l10n.dart';

class MedicineInfoCard extends StatelessWidget {
  final MedicineResponse medicine;
  final int index;

  const MedicineInfoCard({
    super.key,
    required this.medicine,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return Container(
      padding: EdgeInsets.all(16.r),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.brightWhite,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.lightGray,
            blurRadius: 8.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            "assets/Pharmacy Symbol.svg",
            width: 24.w,
            height: 24.h,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${appLocalizations.medicine} $index",
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "${medicine.name}",
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 14.sp,
                    color: AppColors.mediumGray,
                  ),
                ),
                Text(
                  "${medicine.theNumberOfDosesTaken} ${appLocalizations.dose} ${appLocalizations.outOf} ${medicine.totalNumberOfDoses} ${appLocalizations.wasTaken}",
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 14.sp,
                    color: AppColors.mediumGray,
                  ),
                ),
                Text(
                  "${appLocalizations.intervalIn} ${medicine.theDifferenceBetweenDoses} ${appLocalizations.hours}",
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 14.sp,
                    color: AppColors.mediumGray,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
