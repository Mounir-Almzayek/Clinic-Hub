import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/circle_button.dart';
import 'package:project1/presentation/widget/onboarding_widget/container_column.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentPage = 0;
  final PageController _pageController = PageController();

  List<Map<String, String>> onboardingData = [
    {
      'title': 'Just a Tap Away',
      'description': 'Skip the hassle. Start feeling butter',
      'frontImages': "assets/doctors.svg"
    },
    {
      'title': 'Skip the Line',
      'description': 'Book Instantly from Your Phone',
      'frontImages': "assets/patient.svg"
    },
    {
      'title': 'Access Records',
      'description': 'No paperwork. Just tap to view',
      'frontImages': "assets/prescription.svg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 160.h,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              "assets/background.svg",
              width: 325.w,
              height: 270.h,
            ),
          ),
          Positioned(
            top: 215.h,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 200.h,
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return SvgPicture.asset(
                    onboardingData[index]["frontImages"]!,
                    width: 325.w,
                    height: 240.h,
                  );
                },
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: ContainerColumn(
              onboardingData: onboardingData,
              currentPage: currentPage,
            ),
          ),
          Positioned(
            bottom: 30.h,
            right: 30.w,
            child: CircleButton(
              icon: Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.background,
                size: 24.sp,
              ),
              onPressed: nextPage,
            ),
          ),
        ],
      ),
    );
  }

  void nextPage() {
    if (currentPage < onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      context.go(Routes.userHomePath);
    }
  }
}
