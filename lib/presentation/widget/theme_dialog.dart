import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';

import '../../app/styles/app_colors.dart';

class ThemeDialog extends StatelessWidget {
  const ThemeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    String selectedOption = 'Light';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(appLocalizations.yourTheme,
            style: AppTextStyles.language(context).copyWith(fontSize: 20.sp)),
        SizedBox(height: 10.h),
        RadioListTile<String>(
          title: Text(
            "Dark",
            style: AppTextStyles.language(context),
          ),
          value: 'Dark',
          groupValue: selectedOption,
          onChanged: (value) {},
          activeColor: AppColors.darkGreen,
        ),
        RadioListTile<String>(
          title: Text(
            "Light",
            style: AppTextStyles.language(context),
          ),
          value: 'Light',
          groupValue: selectedOption,
          onChanged: (value) {},
          activeColor: AppColors.darkGreen,
        ),
        SizedBox(height: 10.h),
        CustomGreenButton(
            onTap: (){}, isLoading: false, buttonText: appLocalizations.ok)
      ],
    );
  }
}
