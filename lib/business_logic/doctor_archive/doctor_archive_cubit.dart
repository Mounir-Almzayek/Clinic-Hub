import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/doctor_archive/doctor_archive_state.dart';
import 'package:project1/data/models/appointment_response.dart';
import 'package:project1/data/repositories/completed_doctor_appointment_repository.dart';
import 'package:project1/data/repositories/upcoming_doctor_appointment_repository.dart';
import 'package:project1/data/repositories/cancel_appointment_repository.dart';
import '../../app/enums/appointment_status.dart';
import '../../app/utils/async_runner.dart';

class DoctorArchiveCubit extends Cubit<DoctorArchiveState> {
  final AsyncRunner<List<AppointmentResponse>> _runner = AsyncRunner();
  final AsyncRunner _cancelRunner = AsyncRunner();

  DoctorArchiveCubit() : super(DoctorArchiveState.initial());

  Future<void> fetchAppointments({bool isInitial = false}) async {
    if (state.isLoading || (!state.hasMore && !isInitial)) return;

    final int page = isInitial ? 1 : state.currentPage;

    await _runner.run(
      task: (_) async {
        if (state.selectedStatus == AppointmentStatus.completed) {
          return await CompletedDoctorAppointmentRepository.getAppointments(
              page: page);
        } else {
          return await UpcomingDoctorAppointmentRepository.getAppointments(
              page: page);
        }
      },
      onStart: () {
        emit(state.copyWith(isLoading: true));
      },
      onSuccess: (newAppointments) {
        final updatedList = isInitial
            ? newAppointments
            : (state.selectedStatus == AppointmentStatus.completed
                ? [...state.completedAppointments, ...newAppointments]
                : [...state.upcomingAppointments, ...newAppointments]);

        emit(state.copyWith(
          isLoading: false,
          currentPage: page + 1,
          hasMore: newAppointments.length == 5,
          completedAppointments:
              state.selectedStatus == AppointmentStatus.completed
                  ? updatedList
                  : state.completedAppointments,
          upcomingAppointments:
              state.selectedStatus == AppointmentStatus.upcoming
                  ? updatedList
                  : state.upcomingAppointments,
        ));
      },
      onError: (error) {
        emit(state.copyWith(isLoading: false));
        print("خطأ أثناء تحميل المواعيد: $error");
      },
    );
  }

  Future<void> cancelAppointment({
    required int appointmentId,
  }) async {
    await _cancelRunner.run(
      task: (_) async {
        return await CancelAppointmentRepository.cancelAppointment(
          appointmentId: appointmentId,
        );
      },
      onStart: () {
        emit(state.copyWith(isCancelling: true));
      },
      onSuccess: (response) {
        emit(state.copyWith(isCancelling: false));

        // عرض رسالة النجاح من الباك إند
        if (response.success == true) {
          print("رسالة الإلغاء: ${response.message}");
          // إرسال الرسالة للعرض في UI
          emit(state.copyWith(
            cancelMessage: response.message,
            showCancelMessage: true,
          ));
        }
      },
      onError: (error) {
        emit(state.copyWith(isCancelling: false));
        print("خطأ في إلغاء الموعد: $error");
      },
    );
  }

  void removeAppointmentFromList(int appointmentId) {
    final updatedUpcoming = state.upcomingAppointments
        .where((appointment) => appointment.id != appointmentId)
        .toList();

    emit(state.copyWith(
      upcomingAppointments: updatedUpcoming,
    ));
  }

  void changeStatus(AppointmentStatus status) {
    emit(state.copyWith(
      selectedStatus: status,
      currentPage: 1,
      hasMore: true,
    ));

    fetchAppointments(isInitial: true);
  }

  void cancelRequests() {
    _runner.cancel();
    _cancelRunner.cancel();
  }

  void resetCancelMessage() {
    emit(state.copyWith(
      showCancelMessage: false,
      cancelMessage: null,
    ));
  }
}
