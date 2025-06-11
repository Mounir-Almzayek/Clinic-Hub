import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import '../../app/styles/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? hintText;
  final String? suffixSvg;
  final VoidCallback? onSuffixTap;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.controller,
    this.validator,
    this.hintText,
    this.suffixSvg,
    this.onSuffixTap,
    this.keyboardType = TextInputType.text,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: (text) {
        onChanged?.call(text);
      },
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.language(context).copyWith(
          fontSize: 16.sp,
          color: AppColors.mediumGray,
          fontWeight: FontWeight.w300,
        ),
        filled: true,
        fillColor: AppColors.brightWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(
            color: AppColors.lightGray,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(
            color: AppColors.lightGray,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(
            color: AppColors.lightGray,
            width: 1,
          ),
        ),
        suffixIcon: suffixSvg != null
            ? GestureDetector(
                onTap: onSuffixTap,
                child: Padding(
                  padding: EdgeInsets.all(12.r),
                  child: SvgPicture.asset(suffixSvg!),
                ),
              )
            : null,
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
