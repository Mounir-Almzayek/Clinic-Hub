import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/enums/dialog_state.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/about_us_dialog.dart';
import 'package:project1/presentation/widget/language_dialog.dart';
import 'package:project1/presentation/widget/logout_dialog.dart';
import 'package:project1/presentation/widget/qr_code_dialog.dart';
import 'package:project1/presentation/widget/theme_dialog.dart';

class CustomAnimatedDialog extends StatelessWidget {
  final DialogState state;

  const CustomAnimatedDialog({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    double height = 0;
    late Widget whichDialog;

    switch (state) {
      case DialogState.QRCode:
        height = 410.h;
        whichDialog = QrCodeDialog();
        break;
      case DialogState.Language:
        height = 250.h;
        whichDialog = LanguageDialog();
        break;
      case DialogState.Theme:
        height = 270.h;
        whichDialog = ThemeDialog();
        break;
      case DialogState.AboutUs:
        height = 450.h;
        whichDialog = AboutUsDialog();
        break;
      case DialogState.Logout:
        height = 270.h;
        whichDialog = LogoutDialog();
        break;
    }

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
            width: 300.w,
            height: height,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: AppColors.brightWhite,
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: whichDialog,
        ),
      ),
    );
  }
}
