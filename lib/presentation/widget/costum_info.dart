import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

import '../../app/enums/dose_status.dart';
import '../../data/models/medicine_response.dart';

class CustomInfo extends StatelessWidget {
  final MedicineResponse medicineResponse;
  final VoidCallback? onTap;
  const CustomInfo({
    super.key,
    required this.medicineResponse,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    Locale myLocale = Localizations.localeOf(context);
    String currentLanguageCode = myLocale.languageCode;

    return InkWell(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(14.r)),
        child: Container(
          color: AppColors.brightWhite,
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.all(15.w),
            child: Row(
              children: [
                SizedBox(
                  height: 20.h,
                  width: 20.w,
                  child: SvgPicture.asset("assets/drugs.svg"),
                ),
                SizedBox(width: 20.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicineResponse.name,
                        style: AppTextStyles.language(context)
                            .copyWith(fontSize: 16.sp, color: AppColors.dark),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        "${medicineResponse.expectedTime}  •  ${getLocalizedStatus(medicineResponse.rawStatus!, currentLanguageCode)}",
                        style: AppTextStyles.language(context)
                            .copyWith(color: AppColors.mediumGray),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 20.w),
                onTap != null
                    ? Icon(
                        isRtl
                            ? Icons.keyboard_arrow_left_rounded
                            : Icons.keyboard_arrow_right_rounded,
                        color: AppColors.mediumGray,
                        size: 24.sp,
                      )
                    : SizedBox(width: 20.w),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
