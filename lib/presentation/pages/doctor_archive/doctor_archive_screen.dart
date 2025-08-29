import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/doctor_archive/doctor_archive_cubit.dart';
import 'package:project1/business_logic/doctor_archive/doctor_archive_state.dart';
import 'package:project1/presentation/widget/custom_search_field.dart';
import 'package:project1/presentation/widget/loader.dart';
import '../../../app/enums/empty_state.dart';
import '../../widget/appointment_card.dart';
import '../../widget/appointment_status_selection_widget.dart';
import '../../widget/empty_state_widget.dart';
import '../../widget/delete_confirmation_dialog.dart';

class DoctorArchiveScreen extends StatelessWidget {
  final TextEditingController _searchController = TextEditingController();

  DoctorArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              CustomSearchField(
                controller: _searchController,
              ),
              SizedBox(height: 30.h),
              AppointmentStatusSelectionWidget(
                onSelectionChanged: (status) {
                  context.read<DoctorArchiveCubit>().changeStatus(status);
                },
              ),
              SizedBox(height: 30.h),
              const Expanded(
                child: TabBarView(
                  children: [
                    _ArchiveList(isUpcomingTab: true),
                    _ArchiveList(isUpcomingTab: false),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArchiveList extends StatelessWidget {
  final bool isUpcomingTab;
  const _ArchiveList({required this.isUpcomingTab});

  bool _isTodayAppointment(String appointmentDate) {
    final today = DateTime.now();
    final appointmentDateTime = DateTime.tryParse(appointmentDate);

    if (appointmentDateTime == null) return false;

    return today.year == appointmentDateTime.year &&
        today.month == appointmentDateTime.month &&
        today.day == appointmentDateTime.day;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DoctorArchiveCubit, DoctorArchiveState>(
        listener: (context, state) {
      // عرض رسالة الإلغاء من الباك إند
      if (state.showCancelMessage && state.cancelMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              state.cancelMessage!,
              style: AppTextStyles.language(context).copyWith(
                color: Colors.white,
                fontSize: 14.sp,
              ),
            ),
            backgroundColor: AppColors.darkGreen,
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        );

        // إعادة تعيين الرسالة
        context.read<DoctorArchiveCubit>().resetCancelMessage();
      }
    }, child: BlocBuilder<DoctorArchiveCubit, DoctorArchiveState>(
      builder: (context, state) {
        final isUpcoming = isUpcomingTab;
        final isLoading = state.isLoading;
        final appointments = isUpcoming
            ? state.upcomingAppointments
            : state.completedAppointments;

        if (isLoading && appointments.isEmpty) {
          return const Center(child: Loader());
        } else if (appointments.isEmpty) {
          return EmptyStateWidget(
            state: isUpcoming
                ? EmptyState.noAppointments
                : EmptyState.noPreviousMedicalRecord,
          );
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollUpdateNotification) {
              final metrics = notification.metrics;
              final nearBottom =
                  metrics.pixels >= metrics.maxScrollExtent - 100;
              if (nearBottom && !state.isLoading && state.hasMore) {
                context.read<DoctorArchiveCubit>().fetchAppointments();
              }
            }
            return false;
          },
          child: ListView.builder(
            itemCount: appointments.length + (isLoading ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= appointments.length) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: const Center(child: Loader()),
                );
              }
              final appointment = appointments[index];
              final isToday = _isTodayAppointment(appointment.date);

              final appointmentCard = AppointmentCard(
                name: appointment.patientName,
                date: appointment.date,
                startTime: appointment.startTime,
                paid:
                    appointment.status != "finished" ? appointment.paid : null,
                onTap:
                    (isUpcoming && isToday && appointment.status == "upcoming")
                        ? () {
                            context.pushNamed(
                              Routes.doctorIssuePrescription,
                              extra: {
                                'sessionId': appointment.id,
                              },
                            );
                          }
                        : null,
              );

              if (!isUpcoming) {
                final isRtl =
                    Localizations.localeOf(context).languageCode == 'ar';
                return Padding(
                  padding: EdgeInsets.only(bottom: 15.h),
                  child: Dismissible(
                    key: ValueKey(appointment.doctorName + appointment.date),
                    direction: DismissDirection.endToStart,
                    confirmDismiss: (_) async {
                      final bool? shouldDelete = await showDialog<bool>(
                        context: context,
                        builder: (context) => DeleteConfirmationDialog(
                          onConfirm: () {
                            Navigator.of(context).pop(true);
                          },
                        ),
                      );
                      return shouldDelete ?? false;
                    },
                    onDismissed: (_) {
                      // إزالة العنصر من القائمة فوراً
                      context
                          .read<DoctorArchiveCubit>()
                          .removeAppointmentFromList(
                            appointment.id,
                          );
                      // إرسال طلب الإلغاء في الخلفية
                      context.read<DoctorArchiveCubit>().cancelAppointment(
                            appointmentId: appointment.id,
                          );
                    },
                    background: Container(
                      alignment:
                          isRtl ? Alignment.centerLeft : Alignment.centerRight,
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: SvgPicture.asset(
                        'assets/trash-2.svg',
                        width: 24.w,
                        height: 24.h,
                        colorFilter: const ColorFilter.mode(
                            Colors.white, BlendMode.srcIn),
                      ),
                    ),
                    child: appointmentCard,
                  ),
                );
              }
              return Padding(
                padding: EdgeInsets.only(bottom: 15.h),
                child: appointmentCard,
              );
            },
          ),
        );
      },
    ));
  }
}
