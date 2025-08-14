import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../business_logic/examination/examination_bloc.dart';
import '../../../business_logic/medicine_suggestion/medicine_suggestion_bloc.dart';
import 'doctor_examination_screen.dart';

class DoctorExaminationPage extends StatelessWidget {
  final int patientId;
  final int? sessionId;
  const DoctorExaminationPage({
    super.key,
    required this.patientId,
    this.sessionId,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ExaminationBloc()),
        BlocProvider(create: (_) => MedicineSuggestionBloc()),
      ],
      child: DoctorExaminationScreen(
        patientId: patientId,
        sessionId: sessionId,
      ),
    );
  }
}
