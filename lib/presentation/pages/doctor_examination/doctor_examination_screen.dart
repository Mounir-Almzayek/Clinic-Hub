import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/enums/examination_section.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/doctor_examination/diagnosis_section.dart';
import 'package:project1/presentation/widget/doctor_examination/analysis_section.dart';
import 'package:project1/presentation/widget/doctor_examination/medicines_section.dart';
import 'package:project1/presentation/widget/loader.dart';
import 'package:project1/presentation/widget/prescription_success_dialog.dart';
import '../../../business_logic/examination/examination_bloc.dart';
import 'package:project1/data/models/diagnosis_request.dart';
import 'package:project1/data/models/analysis_request.dart';
import 'package:project1/data/models/medicine_request.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_app_bar.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/data/models/medicine_suggestion_response.dart';

class DoctorExaminationScreen extends StatefulWidget {
  final int patientId;
  final int? sessionId;

  const DoctorExaminationScreen({
    super.key,
    required this.patientId,
    this.sessionId,
  });

  @override
  State<DoctorExaminationScreen> createState() =>
      _DoctorExaminationScreenState();
}

class _DoctorExaminationScreenState extends State<DoctorExaminationScreen> {
  late final int patientId;
  late final int? sessionId;
  ExaminationSection selectedSection = ExaminationSection.diagnosis;
  final GlobalKey<AnimatedListState> _diagnosisListKey =
      GlobalKey<AnimatedListState>();
  final GlobalKey<AnimatedListState> _analysisListKey =
      GlobalKey<AnimatedListState>();
  final GlobalKey<AnimatedListState> _medicinesListKey =
      GlobalKey<AnimatedListState>();
  int _lastDiagnosisCount = 0;
  int _lastAnalysisCount = 0;
  int _lastMedicinesCount = 0;

  @override
  void initState() {
    super.initState();
    patientId = widget.patientId;
    sessionId = widget.sessionId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (sessionId != null) {
        context.read<ExaminationBloc>().add(SetSessionId(sessionId!));
      } else {
        context.read<ExaminationBloc>().add(SetPatientId(patientId));
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final state = context.read<ExaminationBloc>().state;
    _lastDiagnosisCount = state.examination.diagnoses.length;
    _lastAnalysisCount = state.examination.analyses.length;
    _lastMedicinesCount = state.examination.medicines.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: S.of(context).medicalExamination,
        trailingWidget: BlocConsumer<ExaminationBloc, ExaminationState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) async {
            if (state.status == ExaminationStatus.success) {
              await showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => PrescriptionSuccessDialog(
                  onDone: () {
                    Navigator.of(context).pop(); // Close dialog
                    Navigator.of(context).pop(); // Close examination page
                  },
                ),
              );
            } else if (state.status == ExaminationStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage!)),
              );
            }
          },
          builder: (context, state) {
            if (state.status == ExaminationStatus.loading) {
              return const Loader();
            }
            return GestureDetector(
              onTap: () {
                context.read<ExaminationBloc>().add(const SubmitExamination());
              },
              child: Icon(Icons.check, color: AppColors.dark),
            );
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            SizedBox(height: 10.h),
            _buildTabSelector(context),
            SizedBox(height: 30.h),
            Expanded(
              child: BlocConsumer<ExaminationBloc, ExaminationState>(
                listenWhen: (previous, current) =>
                    previous.examination.diagnoses.length !=
                        current.examination.diagnoses.length ||
                    previous.examination.analyses.length !=
                        current.examination.analyses.length ||
                    previous.examination.medicines.length !=
                        current.examination.medicines.length,
                listener: (context, state) {
                  final newDiagnosisCount = state.examination.diagnoses.length;
                  final newAnalysisCount = state.examination.analyses.length;
                  final newMedicinesCount = state.examination.medicines.length;
                  if (selectedSection == ExaminationSection.diagnosis) {
                    if (newDiagnosisCount > _lastDiagnosisCount) {
                      _diagnosisListKey.currentState?.insertItem(
                          newDiagnosisCount - 1,
                          duration: const Duration(milliseconds: 600));
                    } else if (newDiagnosisCount < _lastDiagnosisCount) {
                      // الحذف يتم في onRemove
                    }
                  }
                  if (selectedSection == ExaminationSection.analysis) {
                    if (newAnalysisCount > _lastAnalysisCount) {
                      _analysisListKey.currentState?.insertItem(
                          newAnalysisCount - 1,
                          duration: const Duration(milliseconds: 600));
                    } else if (newAnalysisCount < _lastAnalysisCount) {
                      // الحذف يتم في onRemove
                    }
                  }
                  if (selectedSection == ExaminationSection.medicine) {
                    if (newMedicinesCount > _lastMedicinesCount) {
                      _medicinesListKey.currentState?.insertItem(
                          newMedicinesCount - 1,
                          duration: const Duration(milliseconds: 600));
                    } else if (newMedicinesCount < _lastMedicinesCount) {
                      // الحذف يتم في onRemove
                    }
                  }
                  _lastDiagnosisCount = newDiagnosisCount;
                  _lastAnalysisCount = newAnalysisCount;
                  _lastMedicinesCount = newMedicinesCount;
                },
                builder: (context, state) {
                  switch (selectedSection) {
                    case ExaminationSection.diagnosis:
                      return AnimatedList(
                        key: _diagnosisListKey,
                        initialItemCount: state.examination.diagnoses.length,
                        itemBuilder: (context, index, animation) {
                          final diagnosis = state.examination.diagnoses[index];
                          return SizeTransition(
                            sizeFactor: animation,
                            child: DiagnosisSection(
                              initialName: diagnosis.name,
                              initialType: diagnosis.type,
                              initialDescription: diagnosis.description,
                              onChanged: (name, type, description) {
                                context.read<ExaminationBloc>().add(
                                      UpdateDiagnosis(
                                          index,
                                          diagnosis.copyWith(
                                              name: name,
                                              type: type,
                                              description: description)),
                                    );
                              },
                              onRemove: () {
                                final removedDiagnosis = diagnosis;
                                _diagnosisListKey.currentState?.removeItem(
                                  index,
                                  (context, animation) => FadeTransition(
                                    opacity: animation,
                                    child: SizeTransition(
                                      sizeFactor: animation,
                                      child: DiagnosisSection(
                                        initialName: removedDiagnosis.name,
                                        initialType: removedDiagnosis.type,
                                        initialDescription:
                                            removedDiagnosis.description,
                                      ),
                                    ),
                                  ),
                                  duration: const Duration(milliseconds: 600),
                                );
                                context
                                    .read<ExaminationBloc>()
                                    .add(RemoveDiagnosis(index));
                              },
                              index: index,
                            ),
                          );
                        },
                      );
                    case ExaminationSection.analysis:
                      return AnimatedList(
                        key: _analysisListKey,
                        initialItemCount: state.examination.analyses.length,
                        itemBuilder: (context, index, animation) {
                          final analysis = state.examination.analyses[index];
                          return SizeTransition(
                            sizeFactor: animation,
                            child: AnalysisSection(
                              initialName: analysis.name,
                              initialImagePath: analysis.imagePath ?? '',
                              initialDescription: analysis.description,
                              onChanged: (name, imagePath, description) {
                                context.read<ExaminationBloc>().add(
                                      UpdateAnalysis(
                                          index,
                                          analysis.copyWith(
                                              name: name,
                                              imagePath: imagePath,
                                              description: description)),
                                    );
                              },
                              onRemove: () {
                                final removedAnalysis = analysis;
                                _analysisListKey.currentState?.removeItem(
                                  index,
                                  (context, animation) => FadeTransition(
                                    opacity: animation,
                                    child: SizeTransition(
                                      sizeFactor: animation,
                                      child: AnalysisSection(
                                        initialName: removedAnalysis.name,
                                        initialImagePath:
                                            removedAnalysis.imagePath ?? '',
                                        initialDescription:
                                            removedAnalysis.description,
                                      ),
                                    ),
                                  ),
                                  duration: const Duration(milliseconds: 600),
                                );
                                context
                                    .read<ExaminationBloc>()
                                    .add(RemoveAnalysis(index));
                              },
                              index: index,
                            ),
                          );
                        },
                      );
                    case ExaminationSection.medicine:
                      return AnimatedList(
                        key: _medicinesListKey,
                        initialItemCount: state.examination.medicines.length,
                        itemBuilder: (context, index, animation) {
                          final medicine = state.examination.medicines[index];
                          return SizeTransition(
                            sizeFactor: animation,
                            child: MedicinesSection(
                              initialMedicine: medicine.medicine,
                              initialDoseCount: medicine.doseCount,
                              initialIntervalHours: medicine.intervalHours,
                              initialDescription: medicine.description,
                              onChanged:
                                  (med, doseCount, intervalHours, description) {
                                context.read<ExaminationBloc>().add(
                                      UpdateMedicine(
                                        index,
                                        medicine.copyWith(
                                          medicine: med,
                                          doseCount: doseCount,
                                          intervalHours: intervalHours,
                                          description: description,
                                        ),
                                      ),
                                    );
                              },
                              onRemove: () {
                                final removedMedicine = medicine;
                                _medicinesListKey.currentState?.removeItem(
                                  index,
                                  (context, animation) => FadeTransition(
                                    opacity: animation,
                                    child: SizeTransition(
                                      sizeFactor: animation,
                                      child: MedicinesSection(
                                        initialMedicine:
                                            removedMedicine.medicine,
                                        initialDoseCount:
                                            removedMedicine.doseCount,
                                        initialIntervalHours:
                                            removedMedicine.intervalHours,
                                        initialDescription:
                                            removedMedicine.description,
                                      ),
                                    ),
                                  ),
                                  duration: const Duration(milliseconds: 600),
                                );
                                context
                                    .read<ExaminationBloc>()
                                    .add(RemoveMedicine(index));
                              },
                              index: index,
                            ),
                          );
                        },
                      );
                  }
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          switch (selectedSection) {
            case ExaminationSection.diagnosis:
              context.read<ExaminationBloc>().add(
                    AddDiagnosis(
                        DiagnosisRequest(name: '', type: '', description: '')),
                  );
              break;
            case ExaminationSection.analysis:
              context.read<ExaminationBloc>().add(
                    AddAnalysis(AnalysisRequest(
                        name: '', imagePath: null, description: '')),
                  );
              break;
            case ExaminationSection.medicine:
              context.read<ExaminationBloc>().add(
                    AddMedicine(MedicineRequest(
                      medicine: MedicineSuggestionResponse(id: 0, name: ''),
                      doseCount: 1,
                      intervalHours: 1,
                      description: '',
                    )),
                  );
              break;
          }
        },
        backgroundColor: AppColors.darkGreen,
        shape: const CircleBorder(),
        child: Icon(
          Icons.add,
          color: AppColors.brightWhite,
        ),
      ),
    );
  }

  Widget _buildTabSelector(BuildContext context) {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0.r),
      ),
      child: DefaultTabController(
        length: 3,
        child: Builder(
          builder: (context) {
            return TabBar(
              labelStyle: AppTextStyles.language(context).copyWith(
                fontSize: 12.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.brightWhite,
              ),
              unselectedLabelStyle: AppTextStyles.language(context).copyWith(
                fontSize: 12.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mediumGray,
              ),
              onTap: (index) {
                setState(() {
                  selectedSection = getSectionByIndex(index);
                });
              },
              dividerColor: Colors.transparent,
              labelPadding: EdgeInsets.zero,
              labelColor: AppColors.brightWhite,
              unselectedLabelColor: AppColors.mediumGray,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.circular(8.0.r),
              ),
              tabs: [
                Tab(text: S.of(context).diagnosis),
                Tab(text: S.of(context).analysis),
                Tab(text: S.of(context).medicine),
              ],
            );
          },
        ),
      ),
    );
  }
}
