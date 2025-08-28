import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/Homepage_widget/circule_container.dart';

class PercentageSection extends StatelessWidget {
  final double percentage;
  const PercentageSection({
    super.key,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    // تحويل النسبة المئوية من 0-100 إلى 0-1
    double normalizedPercentage = percentage / 100;
    double completedPercentage = 1 - normalizedPercentage;

    return Stack(
      children: [
        Center(
          child: CircularPercentIndicator(
            radius: 110.r,
            animation: true,
            animationDuration: 1400,
            lineWidth: 36.w,
            percent: normalizedPercentage,
            circularStrokeCap: CircularStrokeCap.butt,
            backgroundColor: AppColors.dark,
            progressColor: AppColors.darkGreen,
          ),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 650),
          switchInCurve: Curves.easeInOutBack,
          switchOutCurve: Curves.easeInOutBack,
          transitionBuilder: (Widget child, Animation<double> animation) {
            return ScaleTransition(
              scale: animation,
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.center,
              children: <Widget>[
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            );
          },
          child: normalizedPercentage == 1.0
              ? SizedBox(
                  key: const ValueKey("completeText"),
                  height: 260.h,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 195.h,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: CirculeContainer(
                              percentage: percentage,
                              offsetX: 0.0,
                              offsetY: 6.0),
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox(
                  key: const ValueKey("splitText"),
                  height: 260.h,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 85.h,
                        left: 20.w,
                        child: CirculeContainer(
                            percentage: completedPercentage,
                            offsetX: -6.0,
                            offsetY: 0.0),
                      ),
                      Positioned(
                        top: 85.h,
                        right: 15.w,
                        child: CirculeContainer(
                            percentage: normalizedPercentage,
                            offsetX: 6.0,
                            offsetY: 0.0),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
