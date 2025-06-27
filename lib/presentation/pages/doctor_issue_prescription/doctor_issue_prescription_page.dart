import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../business_logic/prescription/prescription_bloc.dart';
import '../../../business_logic/medicine_suggestion/medicine_suggestion_bloc.dart';
import 'doctor_issue_prescription.dart';

class DoctorIssuePrescriptionPage extends StatelessWidget {
  final String patientId;
  const DoctorIssuePrescriptionPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => PrescriptionBloc()),
        BlocProvider(create: (_) => MedicineSuggestionBloc()),
      ],
      child: DoctorPrescriptionScreen(patientId: patientId),
    );
  }
}
