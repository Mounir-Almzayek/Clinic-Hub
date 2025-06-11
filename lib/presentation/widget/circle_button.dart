import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';

class CircleButton extends StatelessWidget {
  final Icon icon;
  final Function() onPressed;

  const CircleButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
        onPressed: onPressed,
        elevation: 1.0,
        fillColor: AppColors.mediumGreen,
        shape: const CircleBorder(),
        constraints:  BoxConstraints.tightFor(
          width: 60.w,
          height: 60.h,
        ),
        child: icon);
  }
}
