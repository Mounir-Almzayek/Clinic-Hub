
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/doctor_archive/doctor_archive_cubit.dart';
import 'package:project1/presentation/pages/doctor_archive/doctor_archive_screen.dart';

class DoctorArchivePage extends StatelessWidget {
  const DoctorArchivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DoctorArchiveCubit()..fetchAppointments(isInitial: true),
      child: DoctorArchiveScreen(),
    );
  }
}


