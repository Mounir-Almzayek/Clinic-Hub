//import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/enums/empty_state.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/Homepage_widget/Percentage_keys.dart';
import 'package:project1/presentation/widget/costum_info.dart';
import 'package:project1/presentation/widget/Homepage_widget/percentage_section.dart';
import 'package:project1/presentation/widget/empty_state_widget.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> drugs = [
    {
      'title': 'Item 1',
      'status': 'skipped',
      'time' : '10:00am'
    },
    {
      'title': 'Item 2',
      'status': 'now',
      'time' : '10:00am'
    },
    {
      'title': 'Item 3',
      'status': 'waiting',
      'time' : '10:00am'
    },
  ];

  @override
  Widget build(BuildContext context) {
    double percentage = 0.65;
    final appLocalizations = S.of(context);

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          left: 15.w,
          right: 15.w,
        ),
        child: Center(
          child: ListView(children: <Widget>[
            SizedBox(height: 30.h),
            Text(
              appLocalizations.hello_,
              style: AppTextStyles.language(context).copyWith(
                  fontSize: 27.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkGray),
            ),
            SizedBox(
              height: 25.h,
            ),
            PercentageSection(percentage: percentage),
            SizedBox(height: 15.h),
            PercentageKeys(
              text: appLocalizations.completed,
              color: AppColors.darkGreen,
            ),
            PercentageKeys(
              text: appLocalizations.notCompleted,
              color: AppColors.dark,
            ),
            SizedBox(height: 20.h),
            Text(
              appLocalizations.dailyReminders,
              style: AppTextStyles.language(context)
                  .copyWith(fontSize: 18.sp, color: AppColors.dark),
            ),
            SizedBox(height: 20.h),
            percentage == 1.0
                ? EmptyStateWidget(
                    state: EmptyState.noMedications,
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: drugs.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(
                          left: 10.w,
                          right: 10.w,
                          bottom: 20.h,
                        ),
                        child: CostumInfo(
                          title: drugs[index]['title'],
                          timeToTake: drugs[index]['time'],
                          stateOfMedication:  drugs[index]['status'],
                          leadingSvgPath: "assets/drugs.svg",
                        ),
                      );
                    },
                  )
          ]),
        ),
      ),
    );
  }
}
