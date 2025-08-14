import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/enums/dialog_state.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/about_us_dialog.dart';
import 'package:project1/presentation/widget/language_dialog.dart';
import 'package:project1/presentation/widget/logout_dialog.dart';
import 'package:project1/presentation/widget/qr_code_dialog.dart';
import 'package:project1/presentation/widget/theme_dialog.dart';

// ignore: must_be_immutable
class CustomAnimatedDialog extends StatelessWidget {
  final DialogState state;
  int? id;

  CustomAnimatedDialog({super.key, required this.state, this.id});

  @override
  Widget build(BuildContext context) {
    late Widget whichDialog;

    switch (state) {
      case DialogState.qrCode:
        whichDialog = QrCodeDialog(id: id!);
        break;
      case DialogState.language:
        whichDialog = const LanguageDialog();
        break;
      case DialogState.theme:
        whichDialog = const ThemeDialog();
        break;
      case DialogState.aboutUs:
        whichDialog = const AboutUsDialog();
        break;
      case DialogState.logout:
        whichDialog = const LogoutDialog();
        break;
    }

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 300.w,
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
