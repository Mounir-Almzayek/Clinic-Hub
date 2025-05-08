import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/booking/booking_bloc.dart';
import 'package:project1/business_logic/day/day_bloc.dart';
import 'package:project1/business_logic/day/day_event.dart';
import 'package:project1/business_logic/hour/hour_bloc.dart';
import 'package:project1/data/models/doctor_info.dart';
import 'package:project1/presentation/pages/book/book_screen.dart';

class BookPage extends StatelessWidget {
  final DoctorInfo doctorInfo;

  const BookPage({
    super.key,
    required this.doctorInfo,
  });

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DayBloc()..add(FetchAvailableDays(DateTime.now()))),
        BlocProvider(create: (_) => HourBloc()),
        BlocProvider(create: (_) => BookingBloc()),
      ],
      child: BookScreen(doctorInfo: doctorInfo),
    );
  }
}