import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/pages/homepage/homepage_screen.dart';

class Dashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DashboardCubit(),
      child: BlocBuilder<DashboardCubit, int>(
        builder: (context, tabIndex) {
          return Scaffold(
            body: SafeArea(
              child: IndexedStack(
                index: tabIndex,
                children: [
                  HomepageScreen(),
                  ArchivePage(),
                  BookPage(),
                  ProfilePage(),
                ],
              ),
            ),
            bottomNavigationBar: ClipRRect(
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
                    label: 'Home',
                  ),
                  _bottomNavigationBarItem(
                    isSelected: tabIndex == 1,
                    icon: 'assets/archive.svg',
                    iconS: 'assets/archive.svg',
                    label: 'Archive',
                  ),
                  _bottomNavigationBarItem(
                    isSelected: tabIndex == 2,
                    icon: 'assets/book.svg',
                    iconS: 'assets/book.svg',
                    label: 'Book',
                  ),
                  _bottomNavigationBarItem(
                    isSelected: tabIndex == 3,
                    icon: 'assets/profile.svg',
                    iconS: 'assets/profile.svg',
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          );
        },
      ),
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
        duration: Duration(milliseconds: 300),
        builder: (context, scale, child) {
          return Transform.scale(
            scale: scale,
            child: SvgPicture.asset(
              isSelected ? iconS : icon,
              width: 24.w,
              height: 24.h,
            ),
          );
        },
      ),
      label: label,
    );
  }
}

class ArchivePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Archive Page'));
  }
}

class BookPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Book Page'));
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Profile Page'));
  }
}

//////////////////////////////////////////////////// dashboard_cubit.dart

class DashboardCubit extends Cubit<int> {
  DashboardCubit() : super(0);

  void changeTab(int index) => emit(index);
}
