import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';
import '../../app/styles/app_colors.dart';

class QrCodeDialog extends StatelessWidget {
  final int id;
   QrCodeDialog({super.key,required this.id});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 20.h),
        Center(
          child: PrettyQrView.data(
            data: id.toString(),
            errorCorrectLevel: QrErrorCorrectLevel.H,
            decoration: const PrettyQrDecoration(
              shape: PrettyQrSmoothSymbol(
                color: AppColors.dark,
              ),
              // image: PrettyQrDecorationImage(
              //   image: AssetImage('assets/green_logo.png'),
              //   position: PrettyQrDecorationImagePosition.embedded,
              // ),
            ),
          ),
        ),
        SizedBox(height: 20.h),
        CustomGreenButton(
          onTap: () => context.pop(),
          isLoading: false,
          buttonText: appLocalizations.ok,
        )
      ],
    );
  }
}