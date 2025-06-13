import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class PercentageKeys extends StatelessWidget {
  final String text;
  final Color color;

  const PercentageKeys({
    super.key,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 180.w),
        Container(
          height: 13.h,
          width: 13.w,
          decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.all(Radius.circular(60.r)),
              border: Border.all(),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.lightGray,
                  spreadRadius: 2,
                  blurRadius: 20,
                )
              ]),
        ),
        SizedBox(width: 15.w),
        Text(
          text,
          style: AppTextStyles.language(context)
              .copyWith(color: AppColors.darkGray),

        ),
      ],
    );
  }
}
