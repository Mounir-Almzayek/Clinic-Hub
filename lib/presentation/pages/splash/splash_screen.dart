import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/styles/app_colors.dart';
import '../../../business_logic/splash/splash_bloc.dart';
import '../../../business_logic/splash/splash_state.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool showFilled = false;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          showFilled = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) async {
        Future<void> delayedGo(String route) async {
          if (!showFilled) {
            await Future.delayed(const Duration(milliseconds: 500));
          }
          await Future.delayed(const Duration(milliseconds: 1500));
          if (!mounted) return;
          context.go(route);
        }

        if (state is SplashFirstLaunch) {
          await delayedGo(Routes.onboardingPath);
        } else if (state is SplashUnregistered) {
          await delayedGo(Routes.loginPath);
        } else if (state is SplashDataNeeded) {
          await delayedGo(Routes.fillDataPath);
        } else if (state is SplashAppReadyAsDoctor) {
          await delayedGo(Routes.doctorHomePath);
        } else if (state is SplashAppReadyAsUser) {
          await delayedGo(Routes.userHomePath);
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
              child: SizedBox(
                width: 99.w,
                height: 99.w,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/logoAnimated.svg',
                      width: 99.w,
                      height: 99.w,
                    ),
                    if (showFilled)
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 1000),
                        builder: (context, value, child) {
                          return ShaderMask(
                            shaderCallback: (Rect bounds) {
                              return SweepGradient(
                                startAngle: 0,
                                endAngle: 6.29,
                                stops: [value, value],
                                colors: [
                                  Colors.white,
                                  Colors.transparent,
                                ],
                                transform: GradientRotation(-1.5708),
                              ).createShader(bounds);
                            },
                            blendMode: BlendMode.srcIn,
                            child: SvgPicture.asset(
                              'assets/White logo.svg',
                              width: 99.w,
                              height: 99.w,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
