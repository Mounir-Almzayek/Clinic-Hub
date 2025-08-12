import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/medical_record/medical_record_cubit.dart';
import 'package:project1/business_logic/medical_record/medical_record_event.dart';
import 'package:project1/presentation/pages/user_medical_record/user_medical_record_screen.dart';

class UserMedicalRecordPage extends StatelessWidget {
  final int patientId;
  const UserMedicalRecordPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MedicalRecordBloc()..add(LoadMedicalRecord(patientId)),
      child: const UserMedicalRecordScreen(),
    );
  }
}
