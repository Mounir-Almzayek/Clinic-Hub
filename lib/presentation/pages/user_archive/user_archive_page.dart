import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/archive/archive_cubit.dart';
import 'user_archive_screen.dart';

class UserArchivePage extends StatelessWidget {
  const UserArchivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ArchiveCubit(),
      child: UserArchiveScreen(),
    );
  }
}
