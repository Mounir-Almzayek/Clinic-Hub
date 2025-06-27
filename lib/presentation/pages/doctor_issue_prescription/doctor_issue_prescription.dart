import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/enums/prescription_section.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/doctor_prescription/diagnosis_section.dart';
import 'package:project1/presentation/widget/doctor_prescription/analysis_section.dart';
import 'package:project1/presentation/widget/doctor_prescription/medicines_section.dart';
import '../../../business_logic/prescription/prescription_bloc.dart';
import 'package:project1/data/models/diagnosis_request.dart';
import 'package:project1/data/models/analysis_request.dart';
import 'package:project1/data/models/medicine_request.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_app_bar.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class DoctorPrescriptionScreen extends StatefulWidget {
  final String patientId;
  const DoctorPrescriptionScreen({super.key, required this.patientId});

  @override
  State<DoctorPrescriptionScreen> createState() =>
      _DoctorPrescriptionScreenState();
}

class _DoctorPrescriptionScreenState extends State<DoctorPrescriptionScreen> {
  late final String patientId;
  PrescriptionSection selectedSection = PrescriptionSection.diagnosis;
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
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final state = context.read<PrescriptionBloc>().state;
    _lastDiagnosisCount = state.prescription.diagnoses.length;
    _lastAnalysisCount = state.prescription.analyses.length;
    _lastMedicinesCount = state.prescription.medicines.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: S.of(context).prescription,
        trailingWidget: GestureDetector(
          onTap: () {
            context.read<PrescriptionBloc>().add(const SubmitPrescription());
          },
          child: const Icon(Icons.check, color: AppColors.dark),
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
              child: BlocConsumer<PrescriptionBloc, PrescriptionState>(
                listenWhen: (previous, current) =>
                    previous.prescription.diagnoses.length !=
                        current.prescription.diagnoses.length ||
                    previous.prescription.analyses.length !=
                        current.prescription.analyses.length ||
                    previous.prescription.medicines.length !=
                        current.prescription.medicines.length,
                listener: (context, state) {
                  final newDiagnosisCount = state.prescription.diagnoses.length;
                  final newAnalysisCount = state.prescription.analyses.length;
                  final newMedicinesCount = state.prescription.medicines.length;
                  if (selectedSection == PrescriptionSection.diagnosis) {
                    if (newDiagnosisCount > _lastDiagnosisCount) {
                      _diagnosisListKey.currentState?.insertItem(
                          newDiagnosisCount - 1,
                          duration: const Duration(milliseconds: 600));
                    } else if (newDiagnosisCount < _lastDiagnosisCount) {
                      // الحذف يتم في onRemove
                    }
                  }
                  if (selectedSection == PrescriptionSection.analysis) {
                    if (newAnalysisCount > _lastAnalysisCount) {
                      _analysisListKey.currentState?.insertItem(
                          newAnalysisCount - 1,
                          duration: const Duration(milliseconds: 600));
                    } else if (newAnalysisCount < _lastAnalysisCount) {
                      // الحذف يتم في onRemove
                    }
                  }
                  if (selectedSection == PrescriptionSection.medicine) {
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
                    case PrescriptionSection.diagnosis:
                      return AnimatedList(
                        key: _diagnosisListKey,
                        initialItemCount: state.prescription.diagnoses.length,
                        itemBuilder: (context, index, animation) {
                          final diagnosis = state.prescription.diagnoses[index];
                          return SizeTransition(
                            sizeFactor: animation,
                            child: DiagnosisSection(
                              initialName: diagnosis.name,
                              initialType: diagnosis.type,
                              onChanged: (name, type) {
                                context.read<PrescriptionBloc>().add(
                                      UpdateDiagnosis(
                                          index,
                                          diagnosis.copyWith(
                                              name: name, type: type)),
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
                                      ),
                                    ),
                                  ),
                                  duration: const Duration(milliseconds: 600),
                                );
                                context
                                    .read<PrescriptionBloc>()
                                    .add(RemoveDiagnosis(index));
                              },
                              index: index,
                            ),
                          );
                        },
                      );
                    case PrescriptionSection.analysis:
                      return AnimatedList(
                        key: _analysisListKey,
                        initialItemCount: state.prescription.analyses.length,
                        itemBuilder: (context, index, animation) {
                          final analysis = state.prescription.analyses[index];
                          return SizeTransition(
                            sizeFactor: animation,
                            child: AnalysisSection(
                              initialName: analysis.name,
                              initialImagePath: analysis.imagePath,
                              onChanged: (name, imagePath) {
                                context.read<PrescriptionBloc>().add(
                                      UpdateAnalysis(
                                          index,
                                          analysis.copyWith(
                                              name: name,
                                              imagePath: imagePath)),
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
                                            removedAnalysis.imagePath,
                                      ),
                                    ),
                                  ),
                                  duration: const Duration(milliseconds: 600),
                                );
                                context
                                    .read<PrescriptionBloc>()
                                    .add(RemoveAnalysis(index));
                              },
                              index: index,
                            ),
                          );
                        },
                      );
                    case PrescriptionSection.medicine:
                      return AnimatedList(
                        key: _medicinesListKey,
                        initialItemCount: state.prescription.medicines.length,
                        itemBuilder: (context, index, animation) {
                          final medicine = state.prescription.medicines[index];
                          return SizeTransition(
                            sizeFactor: animation,
                            child: MedicinesSection(
                              initialName: medicine.name,
                              initialDoseCount: medicine.doseCount,
                              initialIntervalHours: medicine.intervalHours,
                              onChanged: (name, doseCount, intervalHours) {
                                context.read<PrescriptionBloc>().add(
                                      UpdateMedicine(
                                          index,
                                          medicine.copyWith(
                                            name: name,
                                            doseCount: doseCount,
                                            intervalHours: intervalHours,
                                          )),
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
                                        initialName: removedMedicine.name,
                                        initialDoseCount:
                                            removedMedicine.doseCount,
                                        initialIntervalHours:
                                            removedMedicine.intervalHours,
                                      ),
                                    ),
                                  ),
                                  duration: const Duration(milliseconds: 600),
                                );
                                context
                                    .read<PrescriptionBloc>()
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
            case PrescriptionSection.diagnosis:
              context.read<PrescriptionBloc>().add(
                    AddDiagnosis(DiagnosisRequest(name: '', type: '')),
                  );
              break;
            case PrescriptionSection.analysis:
              context.read<PrescriptionBloc>().add(
                    AddAnalysis(AnalysisRequest(name: '')),
                  );
              break;
            case PrescriptionSection.medicine:
              context.read<PrescriptionBloc>().add(
                    AddMedicine(MedicineRequest(
                        name: '', doseCount: 1, intervalHours: 1)),
                  );
              break;
          }
        },
        backgroundColor: AppColors.darkGreen,
        shape: const CircleBorder(),
        child: const Icon(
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
