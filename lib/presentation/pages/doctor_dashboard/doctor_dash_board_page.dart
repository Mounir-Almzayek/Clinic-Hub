import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/dashboard/dashboard_cubit.dart';
import 'package:project1/business_logic/doctor_info/doctor_info_bloc.dart';
import 'package:project1/business_logic/doctor_info/doctor_info_event.dart';
import 'doctor_dash_board_screen.dart';

class DoctorDashBoardPage extends StatelessWidget {
  const DoctorDashBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DashboardCubit()),
        BlocProvider(create: (_) => DoctorInfoBloc()..add(LoadDoctorInfo())),
      ],
      child: DoctorDashBoardScreen(),
    );
  }
}
