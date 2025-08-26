import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/booking/booking_bloc.dart';
import 'package:project1/business_logic/day/day_bloc.dart';
import 'package:project1/business_logic/day/day_event.dart';
import 'package:project1/business_logic/hour/hour_bloc.dart';

import 'package:project1/data/models/doctors_response.dart';
import 'package:project1/presentation/pages/user_book/user_book_screen.dart';

class UserBookPage extends StatelessWidget {
  final DoctorsResponse doctorInfo;

  const UserBookPage({
    super.key,
    required this.doctorInfo,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (_) => DayBloc()
              ..add(FetchAvailableDays(DateTime.now(), doctorInfo.id))),
        BlocProvider(create: (_) => HourBloc()),
        BlocProvider(create: (_) => BookingBloc()),
      ],
      child: UserBookScreen(doctorInfo: doctorInfo),
    );
  }
}
