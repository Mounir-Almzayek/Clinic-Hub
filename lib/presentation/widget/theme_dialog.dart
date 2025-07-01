import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/theme/theme_cubit.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';

import '../../app/styles/app_colors.dart';

class ThemeDialog extends StatefulWidget {
  const ThemeDialog({super.key});

  @override
  State<ThemeDialog> createState() => _ThemeDialogState();
}

class _ThemeDialogState extends State<ThemeDialog> {
  late bool _isDark;

  @override
  void initState() {
    super.initState();
    _isDark = context.read<ThemeCubit>().state.isDark;
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(appLocalizations.yourTheme,
            style: AppTextStyles.language(context).copyWith(fontSize: 20.sp)),
        SizedBox(height: 10.h),
        RadioListTile<bool>(
          title: Text(
            appLocalizations.light,
            style: AppTextStyles.language(context).copyWith(
                color: AppColors.dark

            ),
          ),
          value: false,
          groupValue: _isDark,
          onChanged: (value) {
            setState(() {
              _isDark = value!;
            });
          },
          activeColor: AppColors.darkGreen,
        ),
        RadioListTile<bool>(
          title: Text(
            appLocalizations.dark,
            style: AppTextStyles.language(context).copyWith(              color: AppColors.dark
            ),
          ),
          value: true,
          groupValue: _isDark,
          onChanged: (value) {
            setState(() {
              _isDark = value!;
            });
          },
          activeColor: AppColors.darkGreen,
        ),
        SizedBox(height: 10.h),
        CustomGreenButton(
            onTap: () {
            context.read<ThemeCubit>().changeTheme(_isDark);
            Navigator.pop(context);
          },
            isLoading: false,
            buttonText: appLocalizations.ok)
      ],
    );
  }
}

