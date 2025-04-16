import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/presentation/pages/splash/splash_screen.dart';
import '../../../business_logic/splash/splash_bloc.dart';
import '../../../business_logic/splash/splash_event.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashBloc()..add(SplashCheckStatus()),
      child: const SplashScreen(),
    );
  }
}