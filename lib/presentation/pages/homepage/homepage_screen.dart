import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/Homepage_widget/container_text.dart';
import 'package:project1/presentation/widget/empty_state.dart';
import 'package:project1/presentation/widget/listTile.dart';
import 'package:project1/presentation/widget/Homepage_widget/percentage_section.dart';

class HomepageScreen extends StatelessWidget {
  final List<Map<String, dynamic>> drugs = [
    {
      'title': 'Item 1',
      'subtitle': 'This is item 1',
      'icon': SvgPicture.asset("assets/drugs.svg"),
    },
    {
      'title': 'Item 2',
      'subtitle': 'This is item 2',
      'icon': SvgPicture.asset("assets/drugs.svg"),
    },
    {
      'title': 'Item 3',
      'subtitle': 'This is item 3',
      'icon': SvgPicture.asset("assets/drugs.svg"),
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
            ContainerText(
              text: appLocalizations.completed,
              color: AppColors.darkGreen,
            ),
            ContainerText(
              text: appLocalizations.NotCompleted,
              color: AppColors.dark,
            ),
            SizedBox(height: 20.h),
            Text(
              appLocalizations.DailyReminders,
              style: AppTextStyles.language(context)
                  .copyWith(fontSize: 18.sp, color: AppColors.dark),
            ),
            SizedBox(height: 20.h),
            percentage == 1.0
                ? EmptyState(
                    svgPicture: 'assets/Layer 7.svg',
                    text: appLocalizations.NoMedications,
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: drugs.length,
                    itemBuilder: (context, index) {
                      final item = drugs[index];
                      return Padding(
                        padding: EdgeInsets.only(
                          left: 10.w,
                          right: 10.w,
                          bottom: 20.h,
                        ),
                        child: Listtile(
                          title: item['title'],
                          subtitle: item['subtitle'],
                          leadingIcon: item['icon'],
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
