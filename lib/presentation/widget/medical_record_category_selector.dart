import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/enums/prescription_section.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';

class MedicalRecordCategorySelector extends StatelessWidget {
  // final ValueChanged<MedicalRecordCategory>? onSelectionChanged;

  const MedicalRecordCategorySelector({
    super.key,
  //  this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: AppColors.brightWhite,
        borderRadius: BorderRadius.circular(8.0.r),
      ),
      child: DefaultTabController(
        length: 3,
        child: TabBar(
          onTap: (index) {
            final selection = getSectionByIndex(index);
            // if (onSelectionChanged != null) {
            //   onSelectionChanged!(selection);
            // }
          },
          dividerColor: Colors.transparent,
          labelPadding: EdgeInsets.zero,
          labelColor: AppColors.brightWhite,
          unselectedLabelColor: AppColors.mediumGray,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            color: AppColors.dark,
            borderRadius: BorderRadius.circular(8.0.r),
          ),
          tabs: [
            Tab(
              child: Text(
                appLocalizations.diagnosis,
                style: AppTextStyles.language(context).copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Tab(
              child: Text(
                appLocalizations.analysis, 
                style: AppTextStyles.language(context).copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Tab(
              child: Text(
                appLocalizations.medicine, 
                style: AppTextStyles.language(context).copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
