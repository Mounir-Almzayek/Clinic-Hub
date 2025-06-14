import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class BirthdateField extends StatelessWidget {
  final String hintText;
  final String? errorText;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;

  const BirthdateField({
    super.key,
    required this.hintText,
    this.errorText,
    required this.controller,
    this.onChanged,
    this.validator,
  });

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1980),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      final dateString = '${pickedDate.toLocal()}'.split(' ')[0];
      controller.text = dateString;
      onChanged?.call(dateString);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';

    return TextFormField(
      onChanged: onChanged,
      controller: controller,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      readOnly: true,
      onTap: () => _selectDate(context),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.language(context).copyWith(
          fontSize: 16.sp,
          color: errorText != null ? AppColors.red : AppColors.mediumGray,
          fontWeight: FontWeight.w300,
        ),
        filled: true,
        fillColor: AppColors.brightWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: errorText != null ? AppColors.red : AppColors.lightGray,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: errorText != null ? AppColors.red : AppColors.lightGray,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: errorText != null ? AppColors.red : AppColors.lightGray,
            width: 1,
          ),
        ),
        suffixIcon: Padding(
          padding: EdgeInsets.all(12.r),
          child: SvgPicture.asset(
            'assets/calendar_add.svg',
            width: 24.w,
          ),
        ),
        errorText: errorText,
      ),
      style: AppTextStyles.language(context).copyWith(
        fontSize: 16.sp,
        color: AppColors.dark,
        fontWeight: FontWeight.w300,
      ),
      textAlign: isRtl ? TextAlign.right : TextAlign.left,
    );
  }
}
