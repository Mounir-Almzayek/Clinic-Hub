import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/styles/app_colors.dart';
import '../../../business_logic/splash/splash_bloc.dart';
import '../../../business_logic/splash/splash_state.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is SplashFirstLaunch) {
          context.go(Routes.onboardingPath);
        } else if (state is SplashUnregistered) {
          context.go(Routes.loginPath);
        } else if (state is SplashDataNeeded) {
          context.go(Routes.fillDataPath);
        } else if (state is SplashAppReadyAsDoctor) {
          context.go(Routes.doctorHomePath);
        } else if (state is SplashAppReadyAsUser) {
          context.go(Routes.userHomePath);
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.lightGreen,
                    AppColors.darkGreen,
                  ],
                ),
              ),
            ),
            Positioned(
              top: -142.h,
              left: -166.w,
              child: Container(
                width: 425.w,
                height: 425.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.1),
                ),
              ),
            ),
            Positioned(
              top: 558.h,
              left: 104.w,
              child: Container(
                width: 425.w,
                height: 425.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.1),
                ),
              ),
            ),
            Center(
              child: SvgPicture.asset(
                'assets/White logo.svg',
                width: 99.w,
                height: 99.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}