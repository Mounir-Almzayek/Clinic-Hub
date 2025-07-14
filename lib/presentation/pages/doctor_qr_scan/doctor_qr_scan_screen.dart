import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/doctor_qr_scan/doctor_qr_scan_cubit.dart';
import 'package:project1/generated/l10n.dart';
import '../../widget/custom_app_bar.dart';

class DoctorQrScanScreen extends StatefulWidget {
  const DoctorQrScanScreen({super.key});

  @override
  State<DoctorQrScanScreen> createState() => _DoctorQrScanScreenState();
}

class _DoctorQrScanScreenState extends State<DoctorQrScanScreen> {
  final MobileScannerController controller = MobileScannerController();
  bool isScanning = true;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: appLocalizations.scanQrCode,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                width: 270.w,
                height: 270.h,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.dark,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14.r),
                  child: MobileScanner(
                    controller: controller,
                    onDetect: (capture) {
                      if (isScanning && capture.barcodes.isNotEmpty) {
                        isScanning = false;
                        final String code =
                            capture.barcodes.first.rawValue ?? '';
                        context
                            .read<DoctorQrScanCubit>()
                            .setScannedQrCode(code);
                        // Validate if code is int
                        final int? patientId = int.tryParse(code);
                        if (patientId == null) {
                          // Show error and do not navigate
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(
                                    'الرمز غير صحيح، يجب أن يكون رقم المريض.')),
                          );
                          isScanning = true;
                          return;
                        }
                        // Navigate to next screen with the scanned patientId as int
                        context.push(Routes.doctorMedicalOptionsPath,
                            extra: patientId);
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Center(
            child: Padding(
              padding: EdgeInsets.fromLTRB(30.w, 0, 30.w, 0),
              child: Text(
                appLocalizations.askPatientToOpenQr,
                style: AppTextStyles.language(context).copyWith(
                  fontSize: 18.sp,
                  color: AppColors.dark,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SizedBox(height: 200.h),
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
