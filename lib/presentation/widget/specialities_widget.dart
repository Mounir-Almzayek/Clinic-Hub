import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/data/models/doctors_response.dart';
import '../../generated/l10n.dart';

class SpecialitiesWidget extends StatelessWidget {
  final DoctorsResponse doctorInfo;

  const SpecialitiesWidget({
    super.key,
    required this.doctorInfo,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';
    final appLocalizations = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          appLocalizations.specialities,
          style: AppTextStyles.language(context).copyWith(
            color: AppColors.darkGray,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 16.w,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isRtl
                      ? doctorInfo.speciality.name
                      : doctorInfo.speciality.name,
                  style: AppTextStyles.language(context).copyWith(
                    color: AppColors.darkGray,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.darkGray,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
