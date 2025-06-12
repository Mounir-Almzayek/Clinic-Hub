import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final VoidCallback onConfirm;

  const DeleteConfirmationDialog({super.key, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/confirm_icon.svg',
              width: 131.w,
              height: 131.h,
            ),
            const SizedBox(height: 16),
            const Text(
              'Please confirm',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Do you want to cancel your appointment medicine?',
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 50,
              width: 200,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // إغلاق النافذة
                // onConfirm(); // تنفيذ الحذف
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.dark,
                minimumSize: const Size(245, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              child: const Text(
                'Done',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
