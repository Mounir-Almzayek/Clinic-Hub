import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/data/models/doctor_info.dart';
import '../../../business_logic/booking/booking_bloc.dart';
import '../../../business_logic/booking/booking_event.dart';
import '../../../business_logic/booking/booking_state.dart';
import '../../../business_logic/day/day_bloc.dart';
import '../../../business_logic/day/day_event.dart';
import '../../../business_logic/day/day_state.dart';
import '../../../business_logic/hour/hour_bloc.dart';
import '../../../business_logic/hour/hour_event.dart';
import '../../../business_logic/hour/hour_state.dart';
import '../../../generated/l10n.dart';
import '../../widget/biography_widget.dart';
import '../../widget/custom_app_bar.dart';
import '../../widget/custom_green_button.dart';
import '../../widget/doctor_info_widget.dart';
import '../../widget/loader.dart';
import '../../widget/month_picker_button.dart';
import '../../widget/section_title.dart';
import '../../widget/selectable_day.dart';
import '../../widget/selectable_hour.dart';
import '../../widget/specialities_widget.dart';

class UserBookScreen extends StatelessWidget {
  final DoctorInfo doctorInfo;

  final ValueNotifier<DateTime> selectedMonthNotifier =
      ValueNotifier(DateTime.now());

  UserBookScreen({
    super.key,
    required this.doctorInfo,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: appLocalizations.doctorDetail,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),
            DoctorInfoWidget(doctorInfo: doctorInfo),
            SizedBox(height: 30.h),
            BiographyWidget(doctorInfo: doctorInfo),
            SizedBox(height: 30.h),
            SpecialitiesWidget(doctorInfo: doctorInfo),
            SizedBox(height: 30.h),
            Row(
              children: [
                SectionTitle(text: appLocalizations.calendar),
                const Spacer(),
                ValueListenableBuilder<DateTime>(
                  valueListenable: selectedMonthNotifier,
                  builder: (context, value, _) {
                    return MonthPickerButton(
                      selectedMonth: selectedMonthNotifier.value,
                      onMonthChanged: (month) {
                        selectedMonthNotifier.value = month;
                        context.read<DayBloc>().add(FetchAvailableDays(month));
                      },
                    );
                  },
                ),
              ],
            ),
            BlocListener<DayBloc, DayState>(
              listener: (context, state) {
                if (state is DayLoaded) {
                  final selectedDay =
                      state.days.firstWhere((d) => d.isSelected);
                  context
                      .read<HourBloc>()
                      .add(FetchAvailableHours(selectedDay.date));
                }
              },
              child: BlocBuilder<DayBloc, DayState>(
                builder: (context, state) {
                  if (state is DayLoading) {
                    return const Center(child: Loader());
                  } else if (state is DayLoaded) {
                    final days = state.days;
                    return SizedBox(
                      height: 80.h,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: days.length,
                        separatorBuilder: (_, __) => SizedBox(width: 20.w),
                        itemBuilder: (context, index) {
                          final day = days[index];
                          return SelectableDay(
                            date: day.date,
                            isSelected: day.isSelected,
                            onTap: () {
                              context.read<DayBloc>().add(SelectDay(day.date));
                            },
                          );
                        },
                      ),
                    );
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            ),
            SizedBox(height: 20.h),
            SectionTitle(text: appLocalizations.time),
            SizedBox(height: 15.h),
            BlocBuilder<HourBloc, HourState>(
              builder: (context, state) {
                if (state is HourLoading) {
                  return const Center(child: Loader());
                } else if (state is HourLoaded) {
                  return SizedBox(
                    height: 36.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.hours.length,
                      separatorBuilder: (_, __) => SizedBox(width: 24.w),
                      itemBuilder: (context, index) {
                        final hour = state.hours[index];
                        return SelectableHour(
                          time: hour.hour,
                          isSelected: hour.isSelected,
                          onTap: () {
                            context.read<HourBloc>().add(SelectHour(hour.hour));
                          },
                        );
                      },
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
            SizedBox(height: 30.h),
            BlocConsumer<BookingBloc, BookingState>(
              listener: (context, state) {
                if (state is BookingSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("appLocalizations.booking_success")),
                  );
                } else if (state is BookingFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.message)),
                  );
                }
              },
              builder: (context, state) {
                return CustomGreenButton(
                  onTap: () {
                    final dayState = context.read<DayBloc>().state;
                    final hourState = context.read<HourBloc>().state;
                    if (dayState is DayLoaded && hourState is HourLoaded) {
                      final selectedDay =
                          dayState.days.firstWhere((d) => d.isSelected).date;
                      final selectedHour =
                          hourState.hours.firstWhere((h) => h.isSelected).hour;
                      context.read<BookingBloc>().add(
                          ConfirmBooking(day: selectedDay, hour: selectedHour));
                    }
                  },
                  isLoading: state is BookingLoading,
                  buttonText: appLocalizations.book,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}