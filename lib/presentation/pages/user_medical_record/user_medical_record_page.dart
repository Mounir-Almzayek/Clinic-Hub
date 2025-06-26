import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/patient_info/patient_info_bloc.dart';
import 'package:project1/business_logic/patient_info/patient_info_event.dart';
import 'package:project1/presentation/pages/user_medical_record/user_medical_record_screen.dart';

class UserMedicalRecordPage extends StatelessWidget {
  const UserMedicalRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>  PatientInfoBloc()..add(LoadPatientInfo()),
      child: UserMedicalRecordScreen(),
    );
  }
}
