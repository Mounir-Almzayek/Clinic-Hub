import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../app/styles/app_colors.dart';
import '../../app/styles/app_text_styles.dart';
import '../../generated/l10n.dart';

class RetryWidget extends StatelessWidget {
  final VoidCallback onRetry;
  const RetryWidget({Key? key, required this.onRetry}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return TextButton(
      onPressed: onRetry,
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
        foregroundColor: AppColors.brightWhite,
        textStyle: AppTextStyles.language(context).copyWith(
          fontSize: 15.sp,
          fontWeight: FontWeight.w300,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.r),
        ),
        backgroundColor: AppColors.darkGreen,
      ),
      child: Text(appLocalizations.retry,
        style: AppTextStyles.language(context).copyWith(
            fontSize: 15.sp,
            fontWeight: FontWeight.w300,
            color: Colors.white
        ),
      ),
    );
  }
}
