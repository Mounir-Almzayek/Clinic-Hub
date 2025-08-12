import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/medical_record/medical_record_cubit.dart';
import 'package:project1/business_logic/medical_record/medical_record_state.dart';
import 'package:project1/presentation/widget/loader.dart';
import 'package:project1/presentation/widget/medical_record_category_selector.dart';
import '../../widget/custom_app_bar.dart';
import 'package:project1/presentation/widget/medical_record/diagnostics_list.dart';
import 'package:project1/presentation/widget/medical_record/analyzes_list.dart';
import 'package:project1/presentation/widget/medical_record/medicines_list.dart';
import 'package:project1/app/enums/examination_section.dart';
import 'package:project1/presentation/widget/empty_state_widget.dart';
import 'package:project1/app/enums/empty_state.dart';

class UserMedicalRecordScreen extends StatefulWidget {
  const UserMedicalRecordScreen({super.key});

  @override
  State<UserMedicalRecordScreen> createState() =>
      _UserMedicalRecordScreenState();
}

class _UserMedicalRecordScreenState extends State<UserMedicalRecordScreen> {
  ExaminationSection selectedSection = ExaminationSection.diagnosis;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "",
      ),
      body: BlocBuilder<MedicalRecordBloc, MedicalRecordState>(
        builder: (context, state) {
          if (state is MedicalRecordLoading) {
            return const Center(child: Loader());
          }
          if (state is MedicalRecordError) {
            return Center(child: Text(state.message));
          }
          if (state is! MedicalRecordLoaded) {
            return const SizedBox();
          }
          final record = state.record;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 5.w),
            child: ListView(
              children: [
                Center(
                  child: Container(
                    height: 90.h,
                    width: 90.w,
                    decoration: BoxDecoration(
                      color: AppColors.mediumGreen,
                      borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    ),
                    child: Center(
                      child: Text(
                        record.fullName.isNotEmpty
                            ? record.fullName.substring(0, 1).toUpperCase()
                            : '',
                        style: AppTextStyles.language(context).copyWith(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.brightWhite),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Center(
                  child: Text(
                    record.fullName,
                    style: AppTextStyles.language(context).copyWith(
                      color: AppColors.dark,
                      fontSize: 19.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      height: 70.h,
                      width: 130.w,
                      decoration: BoxDecoration(
                        color: AppColors.brightWhite,
                        borderRadius: BorderRadius.all(Radius.circular(10.r)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.lightGray,
                            offset: const Offset(-3, 3),
                            spreadRadius: 1,
                            blurRadius: 8,
                          )
                        ],
                      ),
                      child: Center(
                          child: Text(
                        "${record.age}",
                        style: AppTextStyles.language(context),
                      )),
                    ),
                    Container(
                      height: 70.h,
                      width: 130.w,
                      decoration: BoxDecoration(
                        color: AppColors.brightWhite,
                        borderRadius: BorderRadius.all(Radius.circular(10.r)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.lightGray,
                            offset: const Offset(-3, 3),
                            spreadRadius: 1,
                            blurRadius: 8,
                          )
                        ],
                      ),
                      child: Center(
                          child: Text(
                        record.gender,
                        style: AppTextStyles.language(context),
                      )),
                    ),
                  ],
                ),
                SizedBox(height: 30.h),
                MedicalRecordCategorySelector(
                  onSelectionChanged: (section) {
                    setState(() {
                      selectedSection = section;
                    });
                  },
                ),
                SizedBox(height: 30.h),
                Builder(builder: (context) {
                  switch (selectedSection) {
                    case ExaminationSection.diagnosis:
                      if (record.diagnostics.isEmpty) {
                        return const EmptyStateWidget(
                            state: EmptyState.noDisease);
                      }
                      return DiagnosticsList(items: record.diagnostics);
                    case ExaminationSection.analysis:
                      if (record.analyzes.isEmpty) {
                        return const EmptyStateWidget(
                            state: EmptyState.noPreviousMedicalRecord);
                      }
                      return AnalyzesList(items: record.analyzes);
                    case ExaminationSection.medicine:
                      if (record.medicines.isEmpty) {
                        return const EmptyStateWidget(
                            state: EmptyState.noMedications);
                      }
                      return MedicinesList(items: record.medicines);
                  }
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
