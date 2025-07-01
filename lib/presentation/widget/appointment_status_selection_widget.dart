import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../app/enums/appointment_status.dart';
import '../../app/styles/app_colors.dart';
import '../../app/styles/app_text_styles.dart';
import '../../generated/l10n.dart';

class AppointmentStatusSelectionWidget extends StatelessWidget {
  final ValueChanged<AppointmentStatus>? onSelectionChanged;

  const AppointmentStatusSelectionWidget({
    super.key,
    this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: AppColors.brightWhite,
        borderRadius: BorderRadius.circular(8.0.r),
      ),
      child: DefaultTabController(
        length: 2,
        child: TabBar(
          onTap: (index) {
            final selection = appointmentStatusIndex(index);
            if (onSelectionChanged != null) {
              onSelectionChanged!(selection);
            }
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
            Tab(
              child: Text(
                appLocalizations.upcoming,
                style: AppTextStyles.language(context).copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Tab(
              child: Text(
                appLocalizations.completed,
                style: AppTextStyles.language(context).copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
