import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/doctor_qr_scan/doctor_qr_scan_cubit.dart';
import 'doctor_qr_scan_screen.dart';

class DoctorQrScanPage extends StatelessWidget {
  const DoctorQrScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DoctorQrScanCubit(),
      child: const DoctorQrScanScreen(),
    );
  }
}
