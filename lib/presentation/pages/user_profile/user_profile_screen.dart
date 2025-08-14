import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/enums/dialog_state.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/patient_info/patient_info_bloc.dart';
import 'package:project1/business_logic/patient_info/patient_info_state.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_animated_dialog.dart';
import 'package:project1/presentation/widget/loader.dart';
import 'package:project1/presentation/widget/profile_info.dart';
import 'package:project1/presentation/widget/balance_dialog.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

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
                  left: Directionality.of(context) == TextDirection.rtl
                      ? 15.w
                      : null,
                  right: Directionality.of(context) == TextDirection.ltr
                      ? 15.w
                      : null,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Directionality.of(context) == TextDirection.rtl
                        ? Matrix4.rotationY(3.1416)
                        : Matrix4.identity(),
                    child: SvgPicture.asset(
                      'assets/patient_profile.svg',
                      width: 23.w,
                      height: 225.w,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20.h,
                  left: Directionality.of(context) == TextDirection.ltr
                      ? 30.w
                      : null,
                  right: Directionality.of(context) == TextDirection.rtl
                      ? 30.w
                      : null,
                  child: SizedBox(
                      width: 200.w,
                      child: BlocListener<PatientInfoBloc, PatientInfoState>(
                        listener: (context, state) {},
                        child: BlocBuilder<PatientInfoBloc, PatientInfoState>(
                          builder: (context, state) {
                            if (state is PatientInfoLoading) {
                              return const Center(child: Loader());
                            } else if (state is PatientInfoLoaded) {
                              final patientData = state.patientData;
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    patientData.getName(),
                                    style: AppTextStyles.language(context)
                                        .copyWith(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    patientData.number,
                                    style: AppTextStyles.language(context)
                                        .copyWith(
                                      color: AppColors.mediumGray,
                                    ),
                                  ),
                                ],
                              );
                            } else {
                              return const SizedBox();
                            }
                          },
                        ),
                      )),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              children: [
                BlocBuilder<PatientInfoBloc, PatientInfoState>(
                  builder: (context, state) {
                    final onTap = (state is PatientInfoLoaded)
                        ? () => showAnimatedDialog(
                              context,
                              state: DialogState.qrCode,
                              id: state.patientData.id,
                            )
                        : () {};
                    return ProfileTabs(
                      svgPath: 'assets/user_scan.svg',
                      title: appLocalizations.user_scan,
                      onTap: onTap,
                    );
                  },
                ),
                BlocBuilder<PatientInfoBloc, PatientInfoState>(
                  builder: (context, state) {
                    final onTap = (state is PatientInfoLoaded)
                        ? () => context.push(
                              Routes.userMedicalRecordPath,
                              extra: state.patientData.id,
                            )
                        : () {};
                    return ProfileTabs(
                      svgPath: 'assets/medical_record.svg',
                      title: appLocalizations.medical_record,
                      onTap: onTap,
                    );
                  },
                ),
                BlocBuilder<PatientInfoBloc, PatientInfoState>(
                  builder: (context, state) {
                    final onTap = (state is PatientInfoLoaded)
                        ? () => showBalanceDialog(
                              context,
                              state.patientData.balance,
                            )
                        : () {};
                    return ProfileTabs(
                      svgPath: 'assets/wallet.svg',
                      title: appLocalizations.balance,
                      onTap: onTap,
                    );
                  },
                ),
                ProfileTabs(
                  svgPath: 'assets/translate.svg',
                  title: appLocalizations.language,
                  onTap: () => showAnimatedDialog(
                    context,
                    state: DialogState.language,
                  ),
                ),
                ProfileTabs(
                  svgPath: 'assets/theme.svg',
                  title: appLocalizations.theme,
                  onTap: () => showAnimatedDialog(
                    context,
                    state: DialogState.theme,
                  ),
                ),
                ProfileTabs(
                  svgPath: 'assets/about_us.svg',
                  title: appLocalizations.aboutUs,
                  onTap: () => showAnimatedDialog(
                    context,
                    state: DialogState.aboutUs,
                  ),
                ),
                ProfileTabs(
                  svgPath: 'assets/logout.svg',
                  title: appLocalizations.logout,
                  onTap: () => showAnimatedDialog(
                    context,
                    state: DialogState.logout,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void showBalanceDialog(BuildContext context, int? balance) {
    final effectiveBalance = balance ?? 0;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Dialog",
      barrierColor: Colors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) {
        return BalanceDialog(balance: effectiveBalance);
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    );
  }

  void showAnimatedDialog(BuildContext context,
      {required DialogState state, int? id}) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Dialog",
      barrierColor: Colors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) {
        return CustomAnimatedDialog(
          state: state,
          id: id,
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
