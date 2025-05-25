import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';

class LogoutDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(appLocalizations.youWantToLogOut,
            style: AppTextStyles.language(context).copyWith(fontSize: 20.sp)),
        SizedBox(height: 20.h),
        Text(appLocalizations.progressWillBeSaved,
            style: AppTextStyles.language(context)
                .copyWith(color: AppColors.mediumGray)),
        SizedBox(height: 40.h),
        CustomGreenButton(
            onTap: () {}, isLoading: false, buttonText: appLocalizations.ok)
      ],
    );
  }
}
