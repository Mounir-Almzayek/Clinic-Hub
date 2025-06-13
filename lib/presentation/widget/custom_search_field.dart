import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import '../../app/styles/app_text_styles.dart';
import '../../generated/l10n.dart';

class CustomSearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  const CustomSearchField({
    super.key,
    required this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';
    final appLocalizations = S.of(context);

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(64.r),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.text,
        onChanged: (text) {
          onChanged?.call(text);
        },
        decoration: InputDecoration(
          hintText: appLocalizations.search,
          hintStyle: AppTextStyles.language(context).copyWith(
            fontSize: 16.sp,
            color: AppColors.mediumGray,
            fontWeight: FontWeight.w300,
          ),
          filled: true,
          fillColor: AppColors.brightWhite,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(64.r),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(64.r),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(64.r),
            borderSide: BorderSide.none,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.all(12.r),
            child: SvgPicture.asset("assets/search.svg"),
          ),
        ),
        style: AppTextStyles.language(context).copyWith(
          fontSize: 16.sp,
          color: AppColors.dark,
          fontWeight: FontWeight.w300,
        ),
        textAlign: isRtl ? TextAlign.right : TextAlign.left,
      ),
    );
  }
}