import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class Listtile extends StatelessWidget {
  String title;
  String subtitle;
  final Widget leadingIcon;
  final VoidCallback? onTap;
  Listtile(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.leadingIcon,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: leadingIcon,
      title: Text(title),
      subtitle: Text(subtitle),
      titleTextStyle: AppTextStyles.language(context)
          .copyWith(fontSize: 15.sp, color: AppColors.dark),
      subtitleTextStyle:
          AppTextStyles.language(context).copyWith(color: AppColors.mediumGray),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(color: AppColors.lightGray),
      ),
    );
  }
}
