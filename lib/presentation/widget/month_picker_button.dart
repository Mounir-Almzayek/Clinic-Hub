import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:intl/intl.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class MonthPickerButton extends StatelessWidget {
  final DateTime selectedMonth;
  final ValueChanged<DateTime> onMonthChanged;

  const MonthPickerButton({
    super.key,
    required this.selectedMonth,
    required this.onMonthChanged,
  });

  Future<void> _showPicker(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showMonthPicker(
      context: context,
      initialDate: selectedMonth,
      firstDate: DateTime(now.year, now.month),
      lastDate: DateTime(now.year + 1, 12),
    );
    if (picked != null) {
      onMonthChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final monthAbbr = DateFormat.MMM(locale).format(selectedMonth);

    return GestureDetector(
      onTap: () => _showPicker(context),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          children: [
            Text(
              monthAbbr,
              style: AppTextStyles.language(context).copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w300,
              ),
            ),
            Icon(
                locale == 'ar'
                    ? Icons.keyboard_arrow_left_rounded
                    : Icons.keyboard_arrow_right_rounded,
                size: 16.sp,
                color: AppColors.dark),
          ],
        ),
      ),
    );
  }
}
