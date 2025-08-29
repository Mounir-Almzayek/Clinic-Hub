import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import '../../app/styles/app_text_styles.dart';

class CustomDropdown<T> extends StatelessWidget {
  final T? value;
  final List<T> items;
  final String? hintText;
  final String Function(T) itemText;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;

  const CustomDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.itemText,
    this.hintText,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';

    return DropdownButtonFormField<T>(
      value: value,
      items: items.map((T item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(
            itemText(item),
            style: AppTextStyles.language(context).copyWith(
              fontSize: 16.sp,
              color: AppColors.dark,
              fontWeight: FontWeight.w300,
            ),
          ),
        );
      }).toList(),
      onChanged: onChanged,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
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
          borderSide: BorderSide(
            color: AppColors.lightGray,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: AppColors.lightGray,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: AppColors.lightGray,
            width: 1,
          ),
        ),
        suffixIcon: Icon(
          Icons.keyboard_arrow_down,
          color: AppColors.mediumGray,
          size: 24.sp,
        ),
      ),
      style: AppTextStyles.language(context).copyWith(
        fontSize: 16.sp,
        color: AppColors.dark,
        fontWeight: FontWeight.w300,
      ),
      icon: const SizedBox.shrink(),
      dropdownColor: AppColors.brightWhite,
      isExpanded: true,
    );
  }
}
