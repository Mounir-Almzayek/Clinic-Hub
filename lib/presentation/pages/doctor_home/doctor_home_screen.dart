import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/business_logic/doctor_info/doctor_info_bloc.dart';
import 'package:project1/business_logic/doctor_info/doctor_info_event.dart';
import 'package:project1/business_logic/doctor_info/doctor_info_state.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/today_sessions_card.dart';
import 'package:project1/presentation/widget/welcome_widget.dart';
import '../../../app/routes/app_routes.dart';
import '../../widget/big_round_button.dart';

class DoctorHomeScreen extends StatelessWidget {
  const DoctorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    // TODO: Replace with actual user name from your user model
    const String userName = "Mounir";

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          left: 15.w,
          right: 15.w,
        ),
        child: Center(
          child: ListView(
            children: [
              SizedBox(height: 50.h),
              BlocListener<DoctorInfoBloc, DoctorInfoState>(
                  listener: (context, state) {},
                  child: BlocBuilder<DoctorInfoBloc, DoctorInfoState>(
                      builder: (context, state) {
                    if (state is DoctorInfoLoading) {
                      return Column(
                        children: [
                          WelcomeWidget(
                              userName: "",
                              loaded: false,
                              hasError: false,
                              onTap: () {
                                context
                                    .read<DoctorInfoBloc>()
                                    .add(LoadDoctorInfo());
                              }),
                        ],
                      );
                    } else if (state is DoctorInfoLoaded) {
                      final doctorData = state.doctorData;
                      return Column(
                        children: [
                          WelcomeWidget(
                            userName: doctorData.firstName,
                            loaded: true,
                            hasError: false,
                            onTap: () {
                              context
                                  .read<DoctorInfoBloc>()
                                  .add(LoadDoctorInfo());
                            },
                          ),
                        ],
                      );
                    } else if (state is DoctorInfoError) {
                      return Column(
                        children: [
                          WelcomeWidget(
                            userName: "",
                            loaded: true,
                            hasError: true,
                            onTap: () {
                              context
                                  .read<DoctorInfoBloc>()
                                  .add(LoadDoctorInfo());
                            },
                          ),
                        ],
                      );
                    } else {
                      return const SizedBox();
                    }
                  })),
              SizedBox(height: 40.h),
              const TodaySessionsCard(
                totalSessions: 8,
                completedSessions: 5,
              ),
              SizedBox(height: 110.h),
              BigRoundButton(
                iconPath: 'assets/qr_scan.svg',
                label: appLocalizations.tapToScan,
                onTap: () {
                  context.push(Routes.doctorQrScanPath);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}