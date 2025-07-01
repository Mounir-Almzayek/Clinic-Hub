import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../app/styles/app_colors.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final double? iconSize;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? borderRadius;

  const CustomBackButton({
    super.key,
    this.onTap,
    this.width,
    this.height,
    this.iconSize,
    this.backgroundColor,
    this.iconColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () => context.pop(),
      child: Container(
        height: height ?? 40.h,
        width: width ?? 40.w,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.brightWhite,
          borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 15.r)),
          boxShadow:  [
            BoxShadow(
              color: AppColors.lightGray,
              spreadRadius: 1,
              blurRadius: 8,
            )
          ],
        ),
        child: Center(
          child: Icon(
            Icons.arrow_left_rounded,
            size: iconSize ?? 30.sp,
            color: AppColors.dark,
          ),
        ),
      ),
    );
  }
}