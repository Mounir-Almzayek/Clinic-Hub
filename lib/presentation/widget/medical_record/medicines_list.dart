import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/profile_info.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/data/models/medicine_response.dart';

class MedicinesList extends StatelessWidget {
  final List<MedicineResponse> items;
  const MedicinesList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (context, index) => SizedBox(height: 20.h),
      itemBuilder: (context, index) {
        final item = items[index];
        return Center(
          child: Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: Container(
              height: 120.h,
              width: 300.w,
              decoration: BoxDecoration(
                color: AppColors.brightWhite,
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.lightGray,
                    offset: const Offset(0, 3),
                    spreadRadius: 1,
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileTabs(
                    svgPath: 'assets/Pharmacy Symbol.svg',
                    title: appLocalizations.medicine,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 25.w, right: 25.w),
                    child: Text(
                      '${item.name} — ${item.theNumberOfDosesTaken} ${appLocalizations.outOf} ${item.totalNumberOfDoses} ${appLocalizations.dose} (${item.theDifferenceBetweenDoses} ${appLocalizations.hours})',
                      style: AppTextStyles.language(context)
                          .copyWith(color: AppColors.mediumGray),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
