import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/data/models/doctor_info.dart';

import 'loader.dart';

class DoctorInfoWidget extends StatelessWidget {
  final DoctorInfo doctorInfo;
  final VoidCallback? onTap;

  const DoctorInfoWidget({
    super.key,
    required this.doctorInfo,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAR = Localizations.localeOf(context).languageCode == 'ar';
    final activeSpecs = doctorInfo.specialitys.where((s) => s.isSelected);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: AppColors.brightWhite,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                doctorInfo.imageUrl,
                width: 97.w,
                height: 94.h,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: Loader(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                          (loadingProgress.expectedTotalBytes ?? 1)
                          : null,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.broken_image_rounded,
                  size: 50,
                  color: Colors.grey,
                ),
              ),
            ),
            SizedBox(width: 16.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isAR ? doctorInfo.nameAr : doctorInfo.nameEn,
                    style: AppTextStyles.language(context).copyWith(
                      color: AppColors.dark,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    isAR ? activeSpecs.first.nameAr : activeSpecs.first.nameEn ,
                    style: AppTextStyles.language(context).copyWith(
                      color: AppColors.mediumGray,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  // SizedBox(height: 4.h),
                  // Row(
                  //   children: [
                  //     Icon(
                  //       Icons.access_time,
                  //       size: 14.sp,
                  //       color: AppColors.darkGreen,
                  //     ),
                  //     SizedBox(width: 8.w),
                  //     Text(
                  //       doctorInfo.workingHours,
                  //       style: AppTextStyles.language(context).copyWith(
                  //         color: AppColors.mediumGray,
                  //         fontSize: 14.sp,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}