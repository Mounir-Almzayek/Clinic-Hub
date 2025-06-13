import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';

class AboutUsDialog extends StatelessWidget {
  const AboutUsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "${appLocalizations.aboutUs} :",
          style: AppTextStyles.language(context).copyWith(fontSize: 20.sp),
        ),
        SizedBox(height: 10.h),
        const Expanded(child: SizedBox()),
        SizedBox(height: 10.h),
        CustomGreenButton(
            onTap: () => context.pop(),
            isLoading: false,
            buttonText: appLocalizations.ok,
        )
      ],
    );
  }
}
