import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';

class Loader extends StatelessWidget {
  final double? value;

  const Loader({
    super.key,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20.w,
      height: 20.h,
      child: Center(
        child: CircularProgressIndicator(
          value: value,
          strokeWidth: 2.0,
          color: AppColors.dark,
        ),
      ),
    );
  }
}
