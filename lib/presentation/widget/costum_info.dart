import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class CostumInfo extends StatelessWidget {
  final String title;
  final String subtitle;
  final String leadingSvgPath;
  final String? trailingSvgPath;
  final VoidCallback? onTap;
  CostumInfo({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingSvgPath,
    this.onTap,
    this.trailingSvgPath,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(14.r)),
        child: Container(
          color: AppColors.brightWhite,
          height: 75.h,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
                SizedBox(
                  height: 20.h,
                  width: 20.w,
                  child: SvgPicture.asset(leadingSvgPath),
                ),
                SizedBox(width: 20.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.language(context)
                            .copyWith(fontSize: 16.sp, color: AppColors.dark),
                      ),
                      Row(
                        children: [
                          Text(
                            subtitle,
                            style: AppTextStyles.language(context)
                                .copyWith(color: AppColors.mediumGray),
                          ),
                          Text(" | "),
                          Text(
                            subtitle,
                            style: AppTextStyles.language(context)
                                .copyWith(color: AppColors.mediumGray),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(width: 20.w),
                trailingSvgPath == null
                    ? SizedBox()
                    : SizedBox(
                        height: 20.h,
                        width: 20.w,
                        child: SvgPicture.asset(trailingSvgPath!),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
