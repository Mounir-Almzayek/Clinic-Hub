import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/dashboard/dashboard_cubit.dart';
import 'package:project1/business_logic/patient_info/patient_info_bloc.dart';
import 'package:project1/business_logic/patient_info/patient_info_event.dart';
import 'user_dash_board_screen.dart';

class UserDashBoardPage extends StatelessWidget {
  const UserDashBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DashboardCubit()),
        BlocProvider(create: (_) => PatientInfoBloc()..add(LoadPatientInfo())),
      ],
      child: UserDashBoardScreen(),
    );
  }
}