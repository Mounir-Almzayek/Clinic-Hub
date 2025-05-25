import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrCodeDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    
    return Column(
      children: [
        SizedBox(height: 20.h),
        Center(
          child: QrImageView(
            data: 'https://example.com',
            version: QrVersions.auto,
            size: 230.0,
          ),
        ),
        SizedBox(height: 20.h),
        CustomGreenButton(
            onTap: () => context.pop(), isLoading: false, buttonText:appLocalizations.ok )
      ],
    );
  }
}
