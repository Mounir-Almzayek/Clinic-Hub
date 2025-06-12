import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/onboarding_widget/square_button.dart';

import '../../widget/custom_app_bar.dart';
import '../../widget/recipe_info_card.dart';

class UserRecipeDetailsScreen extends StatelessWidget {
  const UserRecipeDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: "Recipe details",
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            RecipeInfoCard(
              // iconPath: 'assets/icons/diagnosis.svg',
              title: 'Diagnosis 1:',
              content: 'Headache, temporary',
              isHighlighted: true,
            ),
            SizedBox(height: 16.h),
            RecipeInfoCard(
              // iconPath: 'assets/icons/analysis.svg',
              title: 'Analysis 1:',
              content: 'Blood test',
            ),
            SizedBox(height: 16.h),
            RecipeInfoCard(
              // iconPath: 'assets/icons/drug.svg',
              title: 'Drug 1:',
              content:
                  'Panadol 1000\n1 dose out of 12 was taken.\nInterval in hours',
            ),
          ],
        ),
      ),
    );
  }
}