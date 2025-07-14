import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/user_archive/user_archive_cubit.dart';
import 'package:project1/data/repositories/completed_appointment_repository.dart';
import 'package:project1/data/repositories/upcoming_appointment_repository.dart';
import 'user_archive_screen.dart';

class UserArchivePage extends StatelessWidget {
  const UserArchivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserArchiveCubit(
        completedRepo: CompletedAppointmentRepository(),
        upcomingRepo: UpcomingAppointmentRepository(),
      )..fetchAppointments(isInitial: true),
      child: UserArchiveScreen(),
    );
  }
}
