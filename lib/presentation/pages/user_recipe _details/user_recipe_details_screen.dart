import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/data/models/recipe_response.dart';
import 'package:project1/presentation/widget/diagnosis_info_card.dart';
import 'package:project1/presentation/widget/analysis_info_card.dart';
import 'package:project1/presentation/widget/medicine_info_card.dart';
import '../../widget/custom_app_bar.dart';
import 'package:project1/generated/l10n.dart';

import '../../widget/section_title.dart';

class UserRecipeDetailsScreen extends StatelessWidget {
  final RecipeResponse recipe;

  const UserRecipeDetailsScreen({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: appLocalizations.recipeDetails,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              recipe.diagnostics.isNotEmpty ?
              SectionTitle(
                text: appLocalizations.diagnosis,
              )
              : SizedBox(),
              SizedBox(height: 16.h),
              ...recipe.diagnostics.asMap().entries.map((entry) => Column(
                    children: [
                      DiagnosisInfoCard(
                        diagnosis: entry.value,
                        index: entry.key + 1,
                      ),
                      SizedBox(height: 20.h),
                    ],
                  )),
              SizedBox(height: 24.h),
              recipe.analyzes.isNotEmpty ?
              SectionTitle(
                text: appLocalizations.analysis,
              )
              : SizedBox(),
              SizedBox(height: 16.h),
              ...recipe.analyzes.asMap().entries.map((entry) => Column(
                    children: [
                      AnalysisInfoCard(
                        analysis: entry.value,
                        index: entry.key + 1,
                      ),
                      SizedBox(height: 20.h),
                    ],
                  )),
              SizedBox(height: 24.h),
              recipe.medicine.isNotEmpty ?
              SectionTitle(
                text: appLocalizations.medicine,
              )
              :  SizedBox(),
              SizedBox(height: 16.h),
              ...recipe.medicine.asMap().entries.map((entry) => Column(
                    children: [
                      MedicineInfoCard(
                        medicine: entry.value,
                        index: entry.key + 1,
                      ),
                      SizedBox(height: 16.h),
                    ],
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
