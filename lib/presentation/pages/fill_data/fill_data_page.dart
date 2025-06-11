import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/fill_data/fill_data_bloc.dart';
import 'fill_data_screen.dart';

class FillDataPage extends StatelessWidget {
  const FillDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FillDataBloc(),
      child: FieldDataScreen(),
    );
  }
}
