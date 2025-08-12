import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/dashboard/dashboard_cubit.dart';
import 'package:project1/presentation/pages/doctor_profile/doctor_profile_screen.dart';
import '../../../generated/l10n.dart';
import '../doctor_archive/doctor_archive_page.dart';
import '../doctor_home/doctor_home_screen.dart';

class DoctorDashBoardScreen extends StatefulWidget {
  const DoctorDashBoardScreen({super.key});

  @override
  State<DoctorDashBoardScreen> createState() => _DoctorDashBoardScreenState();
}

class _DoctorDashBoardScreenState extends State<DoctorDashBoardScreen> {
  bool _isBarVisible = true;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return BlocBuilder<DashboardCubit, int>(
      builder: (context, tabIndex) {
        return Scaffold(
          body: NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              final direction = notification.direction;
              if (direction == ScrollDirection.reverse && _isBarVisible) {
                setState(() => _isBarVisible = false);
              } else if (direction == ScrollDirection.forward &&
                  !_isBarVisible) {
                setState(() => _isBarVisible = true);
              }
              return false;
            },
            child: SafeArea(
              child: IndexedStack(
                index: tabIndex,
                children: const [
                  DoctorHomeScreen(),
                  DoctorArchivePage(),
                  DoctorProfileScreen(),
                ],
              ),
            ),
          ),
          bottomNavigationBar: AnimatedSlide(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            offset: _isBarVisible ? Offset.zero : const Offset(0, 1),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 250),
              opacity: _isBarVisible ? 1 : 0,
              child: IgnorePointer(
                ignoring: !_isBarVisible,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                  child: BottomNavigationBar(
                    unselectedItemColor: AppColors.dark,
                    selectedItemColor: AppColors.darkGreen,
                    onTap: (index) =>
                        context.read<DashboardCubit>().changeTab(index),
                    currentIndex: tabIndex,
                    showSelectedLabels: true,
                    showUnselectedLabels: true,
                    type: BottomNavigationBarType.fixed,
                    backgroundColor: AppColors.background,
                    elevation: 0,
                    selectedLabelStyle: AppTextStyles.language(context),
                    unselectedLabelStyle: AppTextStyles.language(context),
                    items: [
                      _bottomNavigationBarItem(
                        isSelected: tabIndex == 0,
                        icon: 'assets/home.svg',
                        iconS: 'assets/home.svg',
                        label: appLocalizations.home,
                      ),
                      _bottomNavigationBarItem(
                        isSelected: tabIndex == 1,
                        icon: 'assets/archive.svg',
                        iconS: 'assets/archive.svg',
                        label: appLocalizations.archive,
                      ),
                      _bottomNavigationBarItem(
                        isSelected: tabIndex == 2,
                        icon: 'assets/profile.svg',
                        iconS: 'assets/profile.svg',
                        label: appLocalizations.profile,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  BottomNavigationBarItem _bottomNavigationBarItem({
    required bool isSelected,
    required String icon,
    required String iconS,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: TweenAnimationBuilder<double>(
        tween: Tween<double>(
            begin: isSelected ? 1.1 : 1, end: isSelected ? 1.1 : 1),
        duration: const Duration(milliseconds: 300),
        builder: (context, scale, child) {
          return Transform.scale(
            scale: scale,
            child: SvgPicture.asset(
              isSelected ? iconS : icon,
              width: 24.w,
              height: 24.h,
              color: isSelected ? AppColors.darkGreen : AppColors.dark,
            ),
          );
        },
      ),
      label: label,
    );
  }
}
