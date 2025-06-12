import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/custom_search_field.dart';
import '../../widget/appointment_card.dart';
import '../user_recipe _details/user_recipe_details_screen.dart';

class UserArchiveScreen extends StatelessWidget {
  final TextEditingController _searchController = TextEditingController();
  int selectedIndex = 0;
  // 0: Upcoming, 1: Completed
  final List<Map<String, String>> appointments = [
    {
      'name': 'Dr Ahmed Asim',
      'date': 'March 12, 2024',
    },
    {
      'name': 'Dr Sara Khalid',
      'date': 'April 2, 2024',
    },
  ];

  UserArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            CustomSearchField(
              controller: _searchController,
            ),
            SizedBox(height: 30.h),
            Container(
              height: 45.h,
              decoration: BoxDecoration(
                color: AppColors.brightWhite,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selectedIndex == 0
                              ? AppColors.dark
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          'Upcoming',
                          style: AppTextStyles.language(context).copyWith(
                            color: selectedIndex == 0
                                ? Colors.white
                                : AppColors.dark,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selectedIndex == 1
                              ? AppColors.dark
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          'Completed',
                          style: AppTextStyles.language(context).copyWith(
                            color: selectedIndex == 1
                                ? Colors.white
                                : AppColors.dark,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            Expanded(
                child: (appointments.isEmpty)
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      (selectedIndex == 1)
                          ? SvgPicture.asset(
                        'assets/Error 405.svg',
                        width: 237.w,
                        height: 162.h,
                      )
                          : SvgPicture.asset(
                        'assets/no_upcomming_appointments.svg',
                        width: 237.w,
                        height: 162.h,
                      ),
                      SizedBox(height: 16),
                      Text(
                        "There is no previous medical record.",
                        style: TextStyle(color: AppColors.mediumGray),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  itemCount: appointments.length,
                  itemBuilder: (context, index) {
                    final appointment = appointments[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const UserRecipeDetailsScreen(),
                            ),
                          );
                        },
                        child: AppointmentCard(
                          name: appointment['name']!,
                          date: appointment['date']!,
                          onDismissed: () {},
                        ),
                      ),
                    );
                  },
                ))
          ],
        ),
      ),
    );
  }
}
