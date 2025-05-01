import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import '../../app/enums/gender.dart';
import '../../generated/l10n.dart';

/// A single gender option tile
class _GenderOption extends StatelessWidget {
  final Gender gender;
  final bool isSelected;
  final String assetPath;
  final String label;
  final VoidCallback onTap;

  const _GenderOption({
    required this.gender,
    required this.isSelected,
    required this.assetPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.brightWhite,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isSelected ? AppColors.darkGreen : AppColors.brightWhite,
              width: 2,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x29434343),
                blurRadius: 10,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.all(10.r),
                child: SvgPicture.asset(
                  assetPath,
                  width: 100.w,
                  height: 200.h,
                ),
              ),
              Text(
                label,
                style: AppTextStyles.language(context).copyWith(
                  color: isSelected ? AppColors.darkGreen : AppColors.dark,
                  fontSize: 18.sp,
                ),
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}

/// Gender selection widget composed of two [_GenderOption] tiles
class GenderSelection extends StatelessWidget {
  final Gender? selected;
  final ValueChanged<Gender> onChanged;
  final String? errorText;

  const GenderSelection({
    super.key,
    required this.selected,
    required this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _GenderOption(
              gender: Gender.male,
              isSelected: selected == Gender.male,
              assetPath: 'assets/man.svg',
              label: appLocalizations.male,
              onTap: () => onChanged(Gender.male),
            ),
            _GenderOption(
              gender: Gender.female,
              isSelected: selected == Gender.female,
              assetPath: 'assets/woman.svg',
              label: appLocalizations.female,
              onTap: () => onChanged(Gender.female),
            ),
          ],
        ),
        if (errorText != null)
          Padding(
            padding: EdgeInsets.only(left: 5.w, top: 10.h),
            child: Text(
              errorText!,
              style: AppTextStyles.language(context).copyWith(
                fontSize: 12.sp,
                color: AppColors.red,
              ),
            ),
          ),
      ],
    );
  }
}