import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:project1/app/styles/app_colors.dart';
import '../../../generated/l10n.dart';
import '../../app/styles/app_text_styles.dart';
import 'loader.dart';

class SuggestionField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? suffixSvg;
  final VoidCallback? onSuffixTap;
  final ValueChanged<String>? onChanged;
  final Future<List<String>> Function(String) fetchSuggestions;

  const SuggestionField({
    super.key,
    required this.controller,
    required this.fetchSuggestions,
    this.hintText,
    this.suffixSvg,
    this.onSuffixTap,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';
    final local = S.of(context);

    return TypeAheadField<String>(
      controller: controller,
      suggestionsCallback: (pattern) async {
        if (pattern.trim().isEmpty) return [];
        return await fetchSuggestions(pattern);
      },
      loadingBuilder: (context) => SizedBox(
        height: 30.h,
        child: const Center(child: Loader()),
      ),
      errorBuilder: (context, error) {
        return SizedBox(
          height: 40.h,
          child: Center(
            child: Text(
              local.suggestionsLoadingError,
              style: TextStyle(
                color: AppColors.red,
                fontSize: 14.sp,
              ),
            ),
          ),
        );
      },
      itemBuilder: (context, suggestion) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.brightWhite,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: ListTile(
              title: Text(
                suggestion,
                style: AppTextStyles.language(context).copyWith(
                  fontSize: 16.sp,
                  color: AppColors.mediumGray,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        );
      },
      onSelected: (suggestion) {
        controller.text = suggestion;
      },
      emptyBuilder: (context) {
        final trimmed = controller.text.trim();
        if (trimmed.isEmpty) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: EdgeInsets.all(16.r),
          child: TextButton.icon(
            icon: const Icon(Icons.add),
            label: Text(
              local.addValue(trimmed),
              style: AppTextStyles.language(context).copyWith(
                fontSize: 14.sp,
                color: AppColors.dark,
                fontWeight: FontWeight.w300,
              ),
            ),
            onPressed: () {
              FocusScope.of(context).unfocus();
            },
          ),
        );
      },
      builder: (context, _, focusNode) {
        return TextField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.text,
          onChanged: onChanged,
          style: AppTextStyles.language(context).copyWith(
            fontSize: 16.sp,
            color: AppColors.dark,
            fontWeight: FontWeight.w300,
          ),
          textAlign: isRtl ? TextAlign.right : TextAlign.left,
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
            prefixIcon: Padding(
              padding: EdgeInsets.all(12.r),
              child: SvgPicture.asset("assets/search.svg"),
            ),
          ),
        );
      },
    );
  }
}