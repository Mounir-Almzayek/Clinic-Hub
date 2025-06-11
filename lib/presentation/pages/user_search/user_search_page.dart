import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/presentation/pages/user_search/user_search_screen.dart';
import '../../../business_logic/doctor/doctor_bloc.dart';
import '../../../business_logic/speciality/speciality_bloc.dart';
import '../../../business_logic/speciality/speciality_event.dart';

class UserSearchPage extends StatelessWidget {
  const UserSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SpecialityBloc()..add(LoadSpecialities())),
        BlocProvider(create: (_) => DoctorBloc()),
      ],
      child: const UserSearchScreen(),
    );  }
}