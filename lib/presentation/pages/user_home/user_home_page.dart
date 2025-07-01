import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:project1/business_logic/medication/medication_bloc.dart';
// import 'package:project1/business_logic/medication/medication_event.dart';
import 'package:project1/presentation/pages/user_home/user_home_screen.dart';

import '../../../business_logic/medication/medication_bloc.dart';
import '../../../business_logic/medication/medication_event.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(create: (_) => MedicationBloc()..add(FetchMedication())),
    ], child: UserHomeScreen());
  }
}
