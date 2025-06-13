import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/profile_info.dart';
import '../../widget/custom_app_bar.dart';

class UserMedicalRecordScreen extends StatelessWidget {
  const UserMedicalRecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Scaffold(
      appBar: const CustomAppBar(
        title: "",
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 5.w),
        child: ListView(
          children: [
            Center(
              child: Container(
                height: 90.h,
                width: 90.w,
                decoration: BoxDecoration(
                  color: AppColors.mediumGreen,
                  borderRadius: BorderRadius.all(Radius.circular(25.r)),
                ),
                child: Center(
                  child: Text(
                    "Mounir".substring(0, 1).toUpperCase(),
                    style: AppTextStyles.language(context).copyWith(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.brightWhite),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Center(
              child: Text(
                "Mounir Louay Almzayek",
                style: AppTextStyles.language(context).copyWith(
                  color: AppColors.dark,
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  height: 70.h,
                  width: 130.w,
                  decoration: BoxDecoration(
                    color: AppColors.brightWhite,
                    borderRadius: BorderRadius.all(Radius.circular(10.r)),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.lightGray,
                        offset: Offset(-3, 3),
                        spreadRadius: 1,
                        blurRadius: 8,
                      )
                    ],
                  ),
                  child: Center(
                      child: Text(
                    "23 years",
                    style: AppTextStyles.language(context),
                  )),
                ),
                Container(
                  height: 70.h,
                  width: 130.w,
                  decoration: BoxDecoration(
                    color: AppColors.brightWhite,
                    borderRadius: BorderRadius.all(Radius.circular(10.r)),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.lightGray,
                        offset: Offset(-3, 3),
                        spreadRadius: 1,
                        blurRadius: 8,
                      )
                    ],
                  ),
                  child: Center(
                      child: Text(
                    "Male",
                    style: AppTextStyles.language(context),
                  )),
                ),
              ],
            ),
            SizedBox(height: 30.h),
            Text(
              "${appLocalizations.medical_record} :",
              style: AppTextStyles.language(context).copyWith(fontSize: 20.sp),
            ),
            SizedBox(height: 30.h),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              separatorBuilder: (context, index) {
                return SizedBox(height: 20.h);
              },
              itemBuilder: (context, index) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 10.h),
                    child: Container(
                      height: 140.h,
                      width: 300.w,
                      decoration: BoxDecoration(
                        color: AppColors.brightWhite,
                        borderRadius: BorderRadius.all(Radius.circular(10.r)),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.lightGray,
                            offset: Offset(0, 3),
                            spreadRadius: 1,
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProfileTabs(
                              svgPath: 'assets/Stethoscope.svg',
                              title: appLocalizations.diagnosis),
                          Padding(
                            padding: EdgeInsets.only(left: 25.w),
                            child: Text(
                              "•   ",
                              style: AppTextStyles.language(context)
                                  .copyWith(color: AppColors.mediumGray),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 25.w),
                            child: Text(
                              "•   ",
                              style: AppTextStyles.language(context)
                                  .copyWith(color: AppColors.mediumGray),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 25.w),
                            child: Text(
                              "•   ",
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
            ),
          ],
        ),
      ),
    );
  }
}