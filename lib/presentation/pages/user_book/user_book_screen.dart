import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/data/models/doctors_response.dart';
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
import 'package:intl/intl.dart';
import '../../../data/models/booking_request.dart';
import '../../widget/appointment_success_dialog.dart';
import '../../../app/styles/app_colors.dart';
import '../../../app/styles/app_text_styles.dart';

class UserBookScreen extends StatelessWidget {
  final DoctorsResponse doctorInfo;

  final ValueNotifier<DateTime> selectedMonthNotifier =
      ValueNotifier(DateTime(DateTime.now().year, DateTime.now().month));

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
                        context
                            .read<DayBloc>()
                            .add(FetchAvailableDays(month, doctorInfo.id));
                      },
                    );
                  },
                ),
              ],
            ),
            BlocListener<DayBloc, DayState>(
              listener: (context, state) {
                if (state is DayLoaded) {
                  if (state.days.isNotEmpty) {
                    final selectedDay =
                        state.days.firstWhere((d) => d.isSelected);
                    context.read<HourBloc>().add(
                        FetchAvailableHours(selectedDay.date, doctorInfo.id));
                  }
                }
              },
              child: BlocBuilder<DayBloc, DayState>(
                builder: (context, state) {
                  if (state is DayLoading) {
                    return const Center(child: Loader());
                  } else if (state is DayLoaded) {
                    final days = state.days;
                    if (days.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 24.h),
                          child: Text(
                            appLocalizations.noAvailableDays,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.language(context).copyWith(
                              fontSize: 15.sp,
                              color: AppColors.darkGray,
                            ),
                          ),
                        ),
                      );
                    }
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
                            isAvailable: day.isAvailable,
                            onTap: day.isAvailable
                                ? () {
                                    context
                                        .read<DayBloc>()
                                        .add(SelectDay(day.date));
                                  }
                                : null,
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
            Builder(
              builder: (context) {
                final dayState = context.watch<DayBloc>().state;
                if (dayState is! DayLoaded) return const SizedBox();
                final days = dayState.days;
                if (days.isEmpty) return const SizedBox();
                final hasSelectedDay = days.any((d) => d.isSelected);
                if (!hasSelectedDay) return const SizedBox();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                              separatorBuilder: (_, __) =>
                                  SizedBox(width: 24.w),
                              itemBuilder: (context, index) {
                                final hour = state.hours[index];
                                return SelectableHour(
                                  key: ValueKey(hour.start),
                                  time: hour.start,
                                  isSelected: hour.isSelected,
                                  available: hour.available,
                                  onTap: hour.available
                                      ? () {
                                          context
                                              .read<HourBloc>()
                                              .add(SelectHour(hour.start));
                                        }
                                      : null,
                                );
                              },
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: 30.h),
            BlocConsumer<BookingBloc, BookingState>(
              listener: (context, state) {
                if (state is BookingSuccess) {
                  final appLocalizations = S.of(context);
                  final doctorName = doctorInfo.name ?? "";
                  final dayState = context.read<DayBloc>().state;
                  final hourState = context.read<HourBloc>().state;
                  String date = "";
                  String startTime = "";
                  String endTime = "";
                  if (dayState is DayLoaded) {
                    final locale = Localizations.localeOf(context);
                    date = DateFormat('yMMMMd', locale.toString()).format(
                      dayState.days.firstWhere((d) => d.isSelected).date,
                    );
                  }
                  if (hourState is HourLoaded) {
                    final selectedHour =
                        hourState.hours.firstWhere((h) => h.isSelected);
                    startTime = selectedHour.start;
                    endTime = selectedHour.end;
                  }
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AppointmentSuccessDialog(
                      doctorName: doctorName,
                      date: date,
                      startTime: startTime,
                      endTime: endTime,
                      onDone: () {
                        Navigator.of(context).pop(); // Close dialog
                        Navigator.of(context).pop(); // Close booking page
                      },
                    ),
                  );
                } else if (state is BookingFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.message)),
                  );
                }
              },
              builder: (context, state) {
                final dayState = context.watch<DayBloc>().state;
                final hourState = context.watch<HourBloc>().state;
                bool disabled = true;
                if (dayState is DayLoaded && hourState is HourLoaded) {
                  final hasSelectedDay = dayState.days.any((d) => d.isSelected);
                  final hasSelectedHour =
                      hourState.hours.any((h) => h.isSelected);
                  disabled = !(hasSelectedDay && hasSelectedHour);
                }
                return CustomGreenButton(
                  onTap: state is BookingLoading
                      ? null
                      : () {
                          final dayState = context.read<DayBloc>().state;
                          final hourState = context.read<HourBloc>().state;
                          if (dayState is DayLoaded &&
                              hourState is HourLoaded) {
                            final selectedDay = dayState.days
                                .firstWhere((d) => d.isSelected)
                                .date;
                            final selectedHour = hourState.hours
                                .firstWhere((h) => h.isSelected)
                                .start;
                            context.read<BookingBloc>().add(
                                  ConfirmBooking(
                                      request: BookingRequest(
                                    doctorId: doctorInfo.id,
                                    date: selectedDay,
                                    startTime: selectedHour,
                                  )),
                                );
                          }
                        },
                  isLoading: state is BookingLoading,
                  buttonText: appLocalizations.book,
                  disabled: disabled,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
