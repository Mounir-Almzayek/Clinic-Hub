import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/enums/user_role.dart';
import 'package:project1/business_logic/verification/verification_bloc.dart';
import 'verification_screen.dart';

class VerificationPage extends StatelessWidget {
  final String phoneNumber;
  final UserRole role;

  const VerificationPage({
    super.key,
    required this.phoneNumber,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VerificationBloc(),
      child: VerificationScreen(
        phoneNumber: phoneNumber,
        role: role,
      ),
    );
  }
}
