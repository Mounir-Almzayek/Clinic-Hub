import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/back_button_widget.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? trailingWidget;
  final VoidCallback? onBackPressed;

  const CustomAppBar({
    super.key,
    required this.title,
    this.trailingWidget,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: AppColors.background,
        margin: EdgeInsets.fromLTRB(14.w, 20.h, 14.w, 5.h),
        child: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: Center(
            child: CustomBackButton(
              onTap: onBackPressed,
            ),
          ),
          title: Text(
            title,
            style: AppTextStyles.language(context).copyWith(
              fontSize: 20.sp,
              color: AppColors.dark,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
          actions: [
            if (trailingWidget != null)
              Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: trailingWidget!,
              ),
          ],
          centerTitle: true,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}
