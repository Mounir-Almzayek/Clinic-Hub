import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/big_round_button.dart';
import 'package:project1/presentation/widget/or_divider.dart';
import 'package:project1/presentation/widget/custom_app_bar.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:go_router/go_router.dart';

class DoctorMedicalOptionsScreen extends StatelessWidget {
  final int patientId;
  const DoctorMedicalOptionsScreen({Key? key, required this.patientId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Scaffold(
      appBar: const CustomAppBar(title: ''),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BigRoundButton(
              iconPath: 'assets/File_dock_search_light.svg',
              label: appLocalizations.medicalRecord,
              onTap: () {
                context.push(Routes.userMedicalRecordPath, extra: patientId);
              },
            ),
            SizedBox(height: 50.h),
            OrDivider(
              text: appLocalizations.or,
              color: AppColors.lightGray,
            ),
            SizedBox(height: 50.h),
            BigRoundButton(
              iconPath: 'assets/Stethoscope2.svg',
              label: appLocalizations.prescription,
              onTap: () {
                context.push(Routes.doctorIssuePrescriptionPath,
                    extra: patientId,);
              },
            ),
          ],
        ),
      ),
    );
  }
}
