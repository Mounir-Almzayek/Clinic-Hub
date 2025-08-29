import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/profile_info.dart';
import 'package:project1/presentation/widget/loader.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/data/models/analysis_response.dart';

class AnalyzesList extends StatelessWidget {
  final List<AnalysisResponse> items;
  const AnalyzesList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (context, index) => SizedBox(height: 20.h),
      itemBuilder: (context, index) {
        final item = items[index];
        return Center(
          child: Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: Container(
              width: 300.w,
              decoration: BoxDecoration(
                color: AppColors.brightWhite,
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.lightGray,
                    offset: const Offset(0, 3),
                    spreadRadius: 1,
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileTabs(
                    svgPath: 'assets/Test Tube.svg',
                    title: appLocalizations.analysis,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 25.w, right: 25.w),
                    child: Text(
                      '• ${item.name}',
                      style: AppTextStyles.language(context)
                          .copyWith(color: AppColors.mediumGray),
                    ),
                  ),
                  if (item.imagePath.isNotEmpty) ...[
                    SizedBox(height: 12.h),
                    Padding(
                      padding: EdgeInsets.only(
                          left: 25.w, right: 25.w, bottom: 16.h),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.network(
                          item.imagePath,
                          width: double.infinity,
                          height: 150.h,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              width: double.infinity,
                              height: 150.h,
                              decoration: BoxDecoration(
                                color: AppColors.lightGray,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Center(
                                child: Loader(
                                  value: loadingProgress.expectedTotalBytes !=
                                          null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          (loadingProgress.expectedTotalBytes ??
                                              1)
                                      : null,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            width: double.infinity,
                            height: 150.h,
                            decoration: BoxDecoration(
                              color: AppColors.lightGray,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: const Icon(
                              Icons.broken_image_rounded,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
