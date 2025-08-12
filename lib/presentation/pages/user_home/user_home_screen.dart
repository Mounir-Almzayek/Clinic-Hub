import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/enums/empty_state.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/business_logic/medication/medication_bloc.dart';
import 'package:project1/business_logic/medication/medication_state.dart';
import 'package:project1/business_logic/patient_info/patient_info_bloc.dart';
import 'package:project1/business_logic/patient_info/patient_info_event.dart';
import 'package:project1/business_logic/patient_info/patient_info_state.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/Homepage_widget/percentage_keys.dart';
import 'package:project1/presentation/widget/costum_info.dart';
import 'package:project1/presentation/widget/Homepage_widget/percentage_section.dart';
import 'package:project1/presentation/widget/empty_state_widget.dart';
import 'package:project1/presentation/widget/loader.dart';
import 'package:project1/presentation/widget/welcome_widget.dart';
import '../../widget/section_title.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    Locale myLocale = Localizations.localeOf(context);
    String currentLanguageCode = myLocale.languageCode;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          left: 15.w,
          right: 15.w,
        ),
        child: Column(
          children: <Widget>[
            SizedBox(height: 40.h),
            // Pinned welcome header (stays visible while scrolling)
            BlocListener<PatientInfoBloc, PatientInfoState>(
              listener: (context, state) {},
              child: BlocBuilder<PatientInfoBloc, PatientInfoState>(
                builder: (context, state) {
                  if (state is PatientInfoLoading) {
                    return WelcomeWidget(
                      userName: "",
                      loaded: false,
                      hasError: false,
                      onTap: () {
                        context.read<PatientInfoBloc>().add(LoadPatientInfo());
                      },
                    );
                  } else if (state is PatientInfoLoaded) {
                    final patientData = state.patientData;
                    return WelcomeWidget(
                      userName: patientData.firstName,
                      loaded: true,
                      hasError: false,
                      onTap: () {
                        context.read<PatientInfoBloc>().add(LoadPatientInfo());
                      },
                    );
                  } else if (state is PatientInfoError) {
                    return WelcomeWidget(
                      userName: "",
                      loaded: true,
                      hasError: true,
                      onTap: () {
                        context.read<PatientInfoBloc>().add(LoadPatientInfo());
                      },
                    );
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            ),
            SizedBox(height: 10.h),
            // Scrollable content
            Expanded(
              child: ListView(
                children: [
                  BlocBuilder<PatientInfoBloc, PatientInfoState>(
                    builder: (context, state) {
                      if (state is PatientInfoLoaded) {
                        return Column(
                          children: [
                            SizedBox(height: 30.h),
                            PercentageSection(
                              percentage: state.patientData.percentage(),
                            ),
                          ],
                        );
                      } else if (state is PatientInfoLoading) {
                        return Column(
                          children: const [
                            SizedBox(height: 30),
                            PercentageSection(percentage: 0),
                          ],
                        );
                      } else if (state is PatientInfoError) {
                        return Column(
                          children: const [
                            SizedBox(height: 30),
                            PercentageSection(percentage: 0),
                          ],
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                  SizedBox(height: 10.h),
                  PercentageKeys(
                    text: appLocalizations.completed,
                    color: AppColors.darkGreen,
                  ),
                  PercentageKeys(
                    text: appLocalizations.notCompleted,
                    color: AppColors.dark,
                  ),
                  SizedBox(height: 20.h),
                  SectionTitle(
                    text: appLocalizations.dailyReminders,
                  ),
                  SizedBox(height: 20.h),
                  BlocBuilder<MedicationBloc, MedicationState>(
                    builder: (context, state) {
                      if (state is MedicationLoading) {
                        return const Center(child: Loader());
                      } else if (state is MedicationLoaded) {
                        final List<Map<dynamic, dynamic>> allProcessed = [];
                        for (var med in state.med) {
                          allProcessed.addAll(
                            med.processedMedsWithLang(currentLanguageCode),
                          );
                        }
                        return allProcessed.isEmpty
                            ? const EmptyStateWidget(
                                state: EmptyState.noMedications,
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: allProcessed.length,
                                itemBuilder: (context, index) {
                                  final med = allProcessed[index];
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      left: 10.w,
                                      right: 10.w,
                                      bottom: 20.h,
                                    ),
                                    child: CustomInfo(
                                      title: med['name'],
                                      timeToTake: med['expectedTime'],
                                      stateOfMedication: med['status'],
                                      leadingSvgPath: "assets/drugs.svg",
                                    ),
                                  );
                                },
                              );
                      } else {
                        return const SizedBox();
                      }
                    },
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
