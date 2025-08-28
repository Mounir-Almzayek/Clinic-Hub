import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/enums/empty_state.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/business_logic/confirmMed/confirm_med_bloc.dart';
import 'package:project1/business_logic/confirmMed/confirm_med_state.dart';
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
import '../../../app/enums/dose_status.dart';
import '../../../app/styles/app_text_styles.dart';
import '../../../business_logic/confirmMed/confirm_med_event.dart';
import '../../../business_logic/medication/medication_event.dart';
import '../../../data/models/medicine_response.dart';
import '../../widget/custom_green_button.dart';
import '../../widget/section_title.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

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
                  SizedBox(height: 30.h),
                  BlocBuilder<PatientInfoBloc, PatientInfoState>(
                    builder: (context, state) {
                      if (state is PatientInfoLoaded) {
                        return PercentageSection(
                          percentage: state.patientData.percentage(),
                        );
                      } else if (state is PatientInfoLoading) {
                        return PercentageSection(percentage: 0);
                      } else if (state is PatientInfoError) {
                        return PercentageSection(percentage: 0);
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
                  Row(
                    children: [
                      SectionTitle(
                        text: appLocalizations.dailyReminders,
                      ),
                      const Spacer(),
                      BlocBuilder<MedicationBloc, MedicationState>(
                          builder: (context, state) {
                        if (state is MedicationLoading &&
                            state.med.isNotEmpty) {
                          return Padding(
                            padding: EdgeInsets.only(right: 10.w, top: 5.h),
                            child: const Loader(),
                          );
                        } else if (state is MedicationLoading &&
                            state.med.isEmpty) {
                          return SizedBox();
                        }
                        return IconButton(
                            onPressed: () {
                              context
                                  .read<MedicationBloc>()
                                  .add(FetchMedication());
                            },
                            icon: Icon(Icons.loop_rounded));
                      })
                    ],
                  ),
                  SizedBox(height: 20.h),
                  BlocBuilder<MedicationBloc, MedicationState>(
                    builder: (context, state) {
                      if (state is MedicationLoading && state.med.isEmpty) {
                        return const Center(child: Loader());
                      } else if (state is MedicationLoaded ||
                          (state is MedicationLoading &&
                              state.med.isNotEmpty)) {
                        final List<MedicineResponse> allProcessed = [];
                        final meds = state is MedicationLoaded
                            ? (state).med
                            : (state as MedicationLoading).med;

                        for (var med in meds) {
                          allProcessed.addAll(
                            med.processedMeds(),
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
                                        medicineResponse: med,
                                        onTap:
                                            ((med.rawStatus! ==
                                                            DoseStatus.now ||
                                                        med.rawStatus! ==
                                                            DoseStatus
                                                                .skipped) &&
                                                    State is! ConfirmMedLoading)
                                                ? () {
                                                    final confirmMedBloc =
                                                        context.read<
                                                            ConfirmMedBloc>();
                                                    final medicationBloc =
                                                        context.read<
                                                            MedicationBloc>();

                                                    showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return MultiBlocProvider(
                                                          providers: [
                                                            BlocProvider.value(
                                                                value:
                                                                    confirmMedBloc),
                                                            BlocProvider.value(
                                                                value:
                                                                    medicationBloc),
                                                          ],
                                                          child: Dialog(
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          16.r),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(
                                                                          20.w),
                                                              child: BlocListener<
                                                                  ConfirmMedBloc,
                                                                  ConfirmMedState>(
                                                                listener:
                                                                    (context,
                                                                        state) {
                                                                  if (state
                                                                      is ConfirmMedLoaded) {
                                                                    Navigator.of(
                                                                            context)
                                                                        .pop();
                                                                    ScaffoldMessenger.of(
                                                                            context)
                                                                        .showSnackBar(
                                                                      SnackBar(
                                                                          content:
                                                                              Text(appLocalizations.confirmed)),
                                                                    );
                                                                    context
                                                                        .read<
                                                                            MedicationBloc>()
                                                                        .add(
                                                                            FetchMedication());
                                                                  } else if (state
                                                                      is ConfirmMedError) {
                                                                    ScaffoldMessenger.of(
                                                                            context)
                                                                        .showSnackBar(
                                                                      SnackBar(
                                                                          content:
                                                                              Text(state.message)),
                                                                    );
                                                                  }
                                                                },
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      appLocalizations
                                                                          .Confirmation,
                                                                      style: AppTextStyles.language(
                                                                              context)
                                                                          .copyWith(
                                                                        fontSize:
                                                                            18.sp,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        color: AppColors
                                                                            .darkGreen,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                        height:
                                                                            12.h),
                                                                    Text(
                                                                      appLocalizations
                                                                          .AreYouSure(
                                                                              med.name),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      style: AppTextStyles.language(context).copyWith(
                                                                          fontSize: 16
                                                                              .sp,
                                                                          color:
                                                                              AppColors.dark),
                                                                    ),
                                                                    SizedBox(
                                                                        height:
                                                                            20.h),
                                                                    BlocBuilder<
                                                                        ConfirmMedBloc,
                                                                        ConfirmMedState>(
                                                                      builder:
                                                                          (context,
                                                                              state) {
                                                                        return CustomGreenButton(
                                                                          buttonText:
                                                                              appLocalizations.ok,
                                                                          isLoading:
                                                                              state is ConfirmMedLoading,
                                                                          onTap:
                                                                              () {
                                                                            context.read<ConfirmMedBloc>().add(
                                                                                  ConfirmMed(med, appLocalizations.takeTheMedicine, appLocalizations.itsTime(med.name)),
                                                                                );
                                                                          },
                                                                        );
                                                                      },
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  }
                                                : null,
                                      ));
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
