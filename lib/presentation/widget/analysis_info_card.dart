import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/data/models/analysis_response.dart';
import 'package:project1/presentation/widget/loader.dart';

import '../../generated/l10n.dart';

class AnalysisInfoCard extends StatelessWidget {
  final AnalysisResponse analysis;
  final int index;

  const AnalysisInfoCard({
    super.key,
    required this.analysis,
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
            "assets/Test Tube.svg",
            width: 24.w,
            height: 24.h,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${appLocalizations.analysis} $index",
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "${analysis.name}",
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 14.sp,
                    color: AppColors.mediumGray,
                  ),
                ),
                SizedBox(height: 4.h),
                ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                analysis.imagePath,
                width: 220.w,
                height: 200.h,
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
