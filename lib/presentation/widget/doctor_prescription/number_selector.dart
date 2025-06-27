import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class NumberSelector extends StatelessWidget {
  final String label;
  final ValueNotifier<int> valueNotifier;

  const NumberSelector({
    super.key,
    required this.label,
    required this.valueNotifier,
  });

  void _increment() {
    valueNotifier.value++;
  }

  void _decrement() {
    if (valueNotifier.value > 1) {
      valueNotifier.value--;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.language(context).copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: _decrement,
                child: CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGray,
                  child: Icon(
                    Icons.remove,
                    size: 20.sp,
                    color: AppColors.dark,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              ValueListenableBuilder<int>(
                valueListenable: valueNotifier,
                builder: (_, value, __) {
                  return Text('$value', style: TextStyle(fontSize: 16.sp));
                },
              ),
              SizedBox(width: 12.w),
              GestureDetector(
                onTap: _increment,
                child: CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGreen,
                  child:
                      Icon(Icons.add, size: 20.sp, color: AppColors.darkGreen),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
