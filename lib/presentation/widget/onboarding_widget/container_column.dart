import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ContainerColumn extends StatelessWidget {
  final List<Map<String, String>> onboardingData;
  final int currentPage;

  const ContainerColumn({
    super.key,
    required this.onboardingData,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320.h,
      width: 360.w,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40.r),
            topRight: Radius.circular(40.r),
          ),
          border: Border(
            top: BorderSide(
              color: AppColors.lightGray,
              width: 2.w,
            ),
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.lightGray,
              spreadRadius: 2,
              blurRadius: 8,
            )
          ]),
      child: Column(
        children: [
          SizedBox(height: 50.h),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: Text(
              onboardingData[currentPage]["title"]!,
              key: ValueKey(onboardingData[currentPage]["title"]),
              style: AppTextStyles.language(context).copyWith(fontSize: 24, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30.h),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: Text(
              onboardingData[currentPage]["description"]!,
              key: ValueKey(onboardingData[currentPage]["description"]),
              textAlign: TextAlign.center,
              style: AppTextStyles.language(context).copyWith(fontSize: 18, fontWeight: FontWeight.w300),
            ),
          ),
          SizedBox(height: 70.h),
          AnimatedSmoothIndicator(
            activeIndex: currentPage,
            count: onboardingData.length,
            effect: ExpandingDotsEffect(
              activeDotColor: AppColors.darkGreen,
              dotColor: AppColors.lightGray,
              dotHeight: 8.h,
              dotWidth: 7.w,
              spacing: 8,
              expansionFactor: 5,
            ),
          ),
        ],
      ),
    );
  }
}
