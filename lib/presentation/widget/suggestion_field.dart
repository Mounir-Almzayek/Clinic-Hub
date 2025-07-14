import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/styles/app_colors.dart';
import '../../../generated/l10n.dart';
import '../../app/styles/app_text_styles.dart';
import 'package:project1/business_logic/medicine_suggestion/medicine_suggestion_bloc.dart';
import 'package:project1/data/models/medicine_suggestion_response.dart';
import 'loader.dart';

class SuggestionField extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? suffixSvg;
  final VoidCallback? onSuffixTap;
  final ValueChanged<String>? onChanged;
  final Function(MedicineSuggestionResponse)? onMedicineSelected;
  final VoidCallback? onAddNew;

  const SuggestionField({
    super.key,
    required this.controller,
    this.hintText,
    this.suffixSvg,
    this.onSuffixTap,
    this.onChanged,
    this.onMedicineSelected,
    this.onAddNew,
  });

  @override
  State<SuggestionField> createState() => _SuggestionFieldState();
}

class _SuggestionFieldState extends State<SuggestionField> {
  bool showSuggestions = false;
  bool isAdding = false;

  @override
  Widget build(BuildContext context) {
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';
    final local = S.of(context);

    return GestureDetector(
      onTap: () {
        // إغلاق قائمة الاقتراحات عند النقر خارجها
        if (showSuggestions) {
          setState(() {
            showSuggestions = false;
          });
        }
      },
      child: BlocListener<MedicineSuggestionBloc, MedicineSuggestionState>(
        listener: (context, state) {
          if (state.status == MedicineSuggestionStatus.added &&
              state.addedMedicine != null) {
            setState(() {
              widget.controller.text = state.addedMedicine!.name;
              showSuggestions = false;
              isAdding = false;
            });
            widget.onMedicineSelected?.call(state.addedMedicine!);
            widget.onChanged?.call(state.addedMedicine!.name);
          } else if (state.status == MedicineSuggestionStatus.failure) {
            setState(() {
              isAdding = false;
            });
          }
        },
        child: BlocBuilder<MedicineSuggestionBloc, MedicineSuggestionState>(
          builder: (context, state) {
            return Column(
              children: [
                // حقل النص
                TextField(
                  controller: widget.controller,
                  keyboardType: TextInputType.text,
                  onChanged: (value) {
                    widget.onChanged?.call(value);
                    if (value.trim().isNotEmpty) {
                      final bloc = context.read<MedicineSuggestionBloc>();
                      bloc.add(MedicineSuggestionQueryChanged(value.trim()));
                      setState(() {
                        showSuggestions = true;
                      });
                    } else {
                      setState(() {
                        showSuggestions = false;
                      });
                    }
                  },
                  onTap: () {
                    if (widget.controller.text.trim().isNotEmpty) {
                      setState(() {
                        showSuggestions = true;
                      });
                    }
                  },
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 16.sp,
                    color: AppColors.dark,
                    fontWeight: FontWeight.w300,
                  ),
                  textAlign: isRtl ? TextAlign.right : TextAlign.left,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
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
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: SvgPicture.asset("assets/search.svg"),
                    ),
                  ),
                ),

                // قائمة الاقتراحات
                if (showSuggestions) ...[
                  SizedBox(height: 8.h),
                  Container(
                    constraints: BoxConstraints(
                      maxHeight: 300.h,
                      minHeight: 60.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.brightWhite,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.lightGray.withOpacity(0.3),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8.r,
                          offset: Offset(0, 2.h),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: _buildSuggestionsList(state, local),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSuggestionsList(MedicineSuggestionState state, S local) {
    if (state.status == MedicineSuggestionStatus.loading) {
      return Container(
        height: 56.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            const Loader(),
            SizedBox(width: 12.w),
            Text(
              local.loading,
              style: AppTextStyles.language(context).copyWith(
                fontSize: 14.sp,
                color: AppColors.mediumGray,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      );
    }

    // في جميع الحالات الأخرى (loaded, failure, initial) نعرض زر الإضافة
    return SingleChildScrollView(
      child: Column(
        children: [
          // عرض جميع النتائج من API إذا كانت موجودة
          if (state.status == MedicineSuggestionStatus.loaded &&
              state.suggestions.isNotEmpty)
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.suggestions.length,
              itemBuilder: (context, index) {
                final suggestion = state.suggestions[index];
                return _buildSuggestionItem(suggestion, local);
              },
            ),

          // زر إضافة للكلمة الحالية في الحقل (يظهر دائماً)
          _buildAddNewOption(local),
        ],
      ),
    );
  }

  Widget _buildSuggestionItem(MedicineSuggestionResponse suggestion, S local) {
    return Container(
      height: 56.h,
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppColors.brightWhite,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.lightGray.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: ListTile(
        leading: Icon(
          Icons.medication,
          color: AppColors.darkGreen,
          size: 20.w,
        ),
        title: Text(
          suggestion.name,
          style: AppTextStyles.language(context).copyWith(
            fontSize: 16.sp,
            color: AppColors.dark,
            fontWeight: FontWeight.w400,
          ),
        ),
        onTap: () {
          setState(() {
            widget.controller.text = suggestion.name;
            showSuggestions = false;
          });
          widget.onMedicineSelected?.call(suggestion);
          widget.onChanged?.call(suggestion.name);
        },
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      ),
    );
  }

  Widget _buildAddNewOption(S local) {
    final trimmed = widget.controller.text.trim();
    if (trimmed.isEmpty) {
      return const SizedBox.shrink();
    }

    // التحقق من وجود الكلمة في الاقتراحات
    final bloc = context.read<MedicineSuggestionBloc>();
    final currentState = bloc.state;
    final suggestions = currentState.suggestions;

    // إذا كانت الكلمة موجودة في الاقتراحات، لا نعرض زر الإضافة
    final isExactMatch = suggestions.any(
        (suggestion) => suggestion.name.toLowerCase() == trimmed.toLowerCase());

    if (isExactMatch) {
      return const SizedBox.shrink();
    }

    if (isAdding) {
      return Container(
        height: 60.h,
        margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: AppColors.brightWhite,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColors.lightGray.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: ListTile(
          leading: const Loader(),
          title: Text(
            local.loading,
            style: AppTextStyles.language(context).copyWith(
              fontSize: 14.sp,
              color: AppColors.darkGreen,
              fontWeight: FontWeight.w500,
            ),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
        ),
      );
    }

    return Container(
      height: 56.h,
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppColors.brightWhite,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.lightGray.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: ListTile(
        leading: Icon(
          Icons.add_circle_outline,
          color: AppColors.darkGreen,
          size: 20.w,
        ),
        title: Text(
          local.addValue(trimmed),
          style: AppTextStyles.language(context).copyWith(
            fontSize: 16.sp,
            color: AppColors.darkGreen,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: () {
          setState(() {
            isAdding = true;
          });
          widget.onAddNew?.call();
        },
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      ),
    );
  }
}
