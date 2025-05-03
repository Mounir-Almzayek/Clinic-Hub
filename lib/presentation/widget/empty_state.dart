import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class EmptyState extends StatelessWidget {
  final String svgPicture;
  final String text;

  EmptyState({
    super.key,
    required this.svgPicture,
    required this.text,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SizedBox(
            height: 200.h,
            width: 320.w,
            child: SvgPicture.asset(svgPicture),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w),
          child: Text(
            text,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: AppTextStyles.language(context).copyWith(
              fontSize: 15.sp,
              color: AppColors.darkGray,
            ),
          ),
        ),
      ],
    );
  }
}
