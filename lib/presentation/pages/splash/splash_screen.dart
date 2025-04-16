import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../business_logic/splash/splash_bloc.dart';
import '../../../business_logic/splash/splash_state.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is SplashFirstLaunch) {

        } else if (state is SplashUnregistered) {

        } else if (state is SplashDataNeeded) {

        } else if (state is SplashAppReady) {

        }
      },
      child: Scaffold(
        body: Container(),
      ),
    );
  }
}