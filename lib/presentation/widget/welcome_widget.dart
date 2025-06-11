import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';

class WelcomeWidget extends StatelessWidget {
  final String userName;

  const WelcomeWidget({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 25.r,
          backgroundColor: AppColors.dark,
          child: Text(
            userName[0],
            style: AppTextStyles.language(context).copyWith(
              color: AppColors.brightWhite,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).hello(userName),
              style: AppTextStyles.language(context).copyWith(
                fontSize: 16.sp,
                color: AppColors.dark,
              ),
            ),
            Text(
              S.of(context).howCanIHelpYou,
              style: AppTextStyles.language(context).copyWith(
                fontSize: 12.sp,
                color: AppColors.mediumGray,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
