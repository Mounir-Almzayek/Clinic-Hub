import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/enums/empty_state.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';

class EmptyStateWidget extends StatelessWidget {
  final EmptyState state;

  EmptyStateWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    String svgPath = '';
    String message = '';
    final appLocalizations = S.of(context);

    switch (state) {
      case EmptyState.noMedications:
        svgPath = 'assets/no_medications.svg';
        message = appLocalizations.noMedications;
        break;
      case EmptyState.noPreviousMedicalRecord:
        svgPath = 'assets/error.svg';
        message = appLocalizations.noPreviousMedicalRecord;
        break;
      case EmptyState.noAppointments:
        svgPath = 'assets/no_appointments.svg';
        message = appLocalizations.noAppointments;
        break;
      case EmptyState.callUs:
        svgPath = 'assets/call_us.svg';
        message = appLocalizations.callUs;
        break;
      case EmptyState.noDisease:
        svgPath = 'assets/call_us.svg';
        message = appLocalizations.noDisease;
        break;
      default:
        svgPath = 'assets/call_us.svg';
        message = 'There is no result';
    }

    return Column(
      children: [
        Center(
          child: SizedBox(
            height: 200.h,
            width: 320.w,
            child: SvgPicture.asset(svgPath),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w),
          child: Text(
            message,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: AppTextStyles.language(context).copyWith(
              fontSize: 15.sp,
              color: AppColors.darkGray,
            ),
          ),
        ),
      ],
    );
  }
}
