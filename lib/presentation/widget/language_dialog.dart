import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';
import 'package:project1/app/enums/app_language.dart';
import '../../business_logic/language/language_cubit.dart';

class LanguageDialog extends StatefulWidget {
  const LanguageDialog({super.key});

  @override
  State<LanguageDialog> createState() => _LanguageDialogState();
}

class _LanguageDialogState extends State<LanguageDialog> {
  late AppLanguage _selectedLanguage;

  @override
  void initState() {
    super.initState();
    final currentLocale = context.read<LanguageCubit>().state.locale;
    _selectedLanguage = AppLanguage.fromLocale(currentLocale);
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          appLocalizations.yourLanguage,
          style: AppTextStyles.language(context).copyWith(fontSize: 20.sp),
        ),
        SizedBox(height: 10.h),
        RadioListTile<AppLanguage>(
          title: Text(
            appLocalizations.english,
            style: AppTextStyles.language(context).copyWith(
              color: AppColors.dark
            ),
          ),
          value: AppLanguage.english,
          groupValue: _selectedLanguage,
          activeColor: AppColors.darkGreen,
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _selectedLanguage = value;
              });
            }
          },
        ),
        RadioListTile<AppLanguage>(
          title: Text(
            appLocalizations.arabic,
            style: AppTextStyles.language(context).copyWith(
                color: AppColors.dark

            ),
          ),
          value: AppLanguage.arabic,
          groupValue: _selectedLanguage,
          activeColor: AppColors.darkGreen,
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _selectedLanguage = value;
              });
            }
          },
        ),
        SizedBox(height: 10.h),
        CustomGreenButton(
          onTap: () {
            context.read<LanguageCubit>().changeLanguage(_selectedLanguage);
            Navigator.pop(context);
          },
          isLoading: false,
          buttonText: appLocalizations.ok,
        ),
      ],
    );
  }
}