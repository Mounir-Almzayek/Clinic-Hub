import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/enums/empty_state.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/Homepage_widget/percentage_keys.dart';
import 'package:project1/presentation/widget/costum_info.dart';
import 'package:project1/presentation/widget/Homepage_widget/percentage_section.dart';
import 'package:project1/presentation/widget/empty_state_widget.dart';
import 'package:project1/presentation/widget/welcome_widget.dart';
import '../../widget/section_title.dart';

class UserHomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> drugs = [
    {'title': 'Item 1', 'status': 'skipped', 'time': '10:00am'},
    {'title': 'Item 2', 'status': 'now', 'time': '10:00am'},
    {'title': 'Item 3', 'status': 'waiting', 'time': '10:00am'},
  ];

  UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double percentage = 0.40;
    final appLocalizations = S.of(context);
    // TODO: Replace with actual user name from your user model
    const String userName = "Mounir";

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          left: 15.w,
          right: 15.w,
        ),
        child: Center(
          child: ListView(
            children: <Widget>[
              SizedBox(height: 40.h),
              const WelcomeWidget(userName: userName),
              SizedBox(height: 30.h),
              PercentageSection(percentage: percentage),
              SizedBox(height: 10.h),
              PercentageKeys(
                text: appLocalizations.completed,
                color: AppColors.darkGreen,
              ),
              PercentageKeys(
                text: appLocalizations.notCompleted,
                color: AppColors.dark,
              ),
              SizedBox(height: 20.h),
              SectionTitle(
                text: appLocalizations.dailyReminders,
              ),
              SizedBox(height: 20.h),
              drugs.isEmpty
                  ? const EmptyStateWidget(
                      state: EmptyState.noMedications,
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: drugs.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(
                            left: 10.w,
                            right: 10.w,
                            bottom: 20.h,
                          ),
                          child: CustomInfo(
                            title: drugs[index]['title'],
                            timeToTake: drugs[index]['time'],
                            stateOfMedication: drugs[index]['status'],
                            leadingSvgPath: "assets/drugs.svg",
                          ),
                        );
                      },
                    ),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}