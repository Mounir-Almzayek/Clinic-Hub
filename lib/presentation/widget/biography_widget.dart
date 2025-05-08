import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:readmore/readmore.dart';
import '../../data/models/doctor_info.dart';
import '../../generated/l10n.dart';

class BiographyWidget extends StatelessWidget {
  final DoctorInfo doctorInfo;

  const BiographyWidget({
    super.key,
    required this.doctorInfo,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';
    final appLocalizations = S.of(context);
    final bio = isRtl ? doctorInfo.bioAr : doctorInfo.bioEn;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          appLocalizations.biography,
          style: AppTextStyles.language(context).copyWith(
            color: AppColors.darkGray,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        ReadMoreText(
          bio.isEmpty ? appLocalizations.noBiography : bio,
          trimLines: 4,
          trimMode: TrimMode.Line,
          trimCollapsedText: appLocalizations.readMore,
          trimExpandedText: appLocalizations.readLess,
          moreStyle: AppTextStyles.language(context).copyWith(
            color: AppColors.darkGreen,
            fontSize: 13.sp,
            fontWeight: FontWeight.w200,
          ),
          lessStyle: AppTextStyles.language(context).copyWith(
            color: AppColors.darkGreen,
            fontSize: 13.sp,
            fontWeight: FontWeight.w200,
          ),
          textAlign: TextAlign.start,
          style: AppTextStyles.language(context).copyWith(
            color: AppColors.darkGray,
            fontSize: 13.sp,
            fontWeight: FontWeight.w200,
          ),
        ),
      ],
    );
  }
}
