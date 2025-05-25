import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/enums/dialog_state.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/dialog_profile.dart';
import 'package:project1/presentation/widget/profile_info.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 260.h,
            width: 360.w,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: SvgPicture.asset(
                    'assets/square_background.svg',
                    width: 360.w,
                    height: 260.w,
                  ),
                ),
                Positioned(
                  bottom: 0.h,
                  right: 15.w,
                  child: SvgPicture.asset(
                    'assets/patient_profile.svg',
                    width: 23.w,
                    height: 225.w,
                  ),
                ),
                Positioned(
                    bottom: 10.h,
                    left: 10.w,
                    child: SizedBox(
                      width: 240.w,
                      child: ListTile(
                        title: Text("Mounir Al-Mzayek"),
                        titleTextStyle: AppTextStyles.language(context)
                            .copyWith(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.background),
                        subtitle: Text("0967916041"),
                        subtitleTextStyle: AppTextStyles.language(context)
                            .copyWith(color: AppColors.mediumGray),
                      ),
                    ))
              ],
            ),
          ),
          SizedBox(height: 20.h),
          profile_info(
            svgPath: 'assets/user_scan.svg',
            title: appLocalizations.user_scan,
            onTap: () => showAnimatedDialog(
              context,
              state: DialogState.QRCode,
            ),
          ),
          profile_info(
            svgPath: 'assets/medical_record.svg',
            title: appLocalizations.medical_record,
            onTap: () => context.push(Routes.medicalRecordPath),
          ),
          profile_info(
            svgPath: 'assets/translate.svg',
            title: appLocalizations.language,
            onTap: () => showAnimatedDialog(
              context,
              state: DialogState.Language,
            ),
          ),
          profile_info(
            svgPath: 'assets/theme.svg',
            title: appLocalizations.theme,
            onTap: () => showAnimatedDialog(
              context,
              state: DialogState.Theme,
            ),
          ),
          profile_info(
            svgPath: 'assets/about_us.svg',
            title: appLocalizations.aboutUs,
            onTap: () => showAnimatedDialog(
              context,
              state: DialogState.AboutUs,
            ),
          ),
          profile_info(
            svgPath: 'assets/logout.svg',
            title: appLocalizations.logout,
            onTap: () => showAnimatedDialog(
              context,
              state: DialogState.Logout,
            ),
          ),
        ],
      ),
    );
  }

  void showAnimatedDialog(BuildContext context, {required DialogState state}) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Dialog",
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) {
        return CustomAnimatedDialog(
          state: state,
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    );
  }
}
