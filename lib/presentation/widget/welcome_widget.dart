import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';

class WelcomeWidget extends StatelessWidget {
  final String userName;
  final bool loaded;
  final bool hasError;
  final Function() onTap;

  const WelcomeWidget({
    super.key,
    required this.userName,
    required this.loaded,
    required this.hasError,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
        final appLocalizations = S.of(context);

    return Row(
      children: [
        CircleAvatar(
          radius: 25.r,
          backgroundColor: AppColors.dark,
          child: Text(
            loaded ? (hasError ? "!" : userName[0]) : "⏳",
            style: AppTextStyles.language(context).copyWith(
              color: AppColors.brightWhite,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                loaded
                    ? (hasError
                        ? appLocalizations.retry
                        : S.of(context).hello(
                              userName,
                            ))
                    : appLocalizations.loading,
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
        ),
        loaded
            ? IconButton(onPressed: onTap, icon: Icon(Icons.loop_rounded))
            : SizedBox()
      ],
    );
  }
}
