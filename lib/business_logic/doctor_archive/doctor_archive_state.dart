import '../../app/enums/appointment_status.dart';
import '../../data/models/appointment_response.dart';

class DoctorArchiveState {
  final AppointmentStatus selectedStatus;
  final List<AppointmentResponse> upcomingAppointments;
  final List<AppointmentResponse> completedAppointments;
  final bool isLoading;
  final bool hasMore;
  final int currentPage;

  DoctorArchiveState({
    required this.selectedStatus,
    required this.upcomingAppointments,
    required this.completedAppointments,
    required this.isLoading,
    required this.hasMore,
    required this.currentPage,
  });

  factory DoctorArchiveState.initial() {
    return DoctorArchiveState(
      selectedStatus: AppointmentStatus.upcoming,
      upcomingAppointments: [],
      completedAppointments: [],
      isLoading: false,
      hasMore: true,
      currentPage: 1, 
    );
  }

  List<AppointmentResponse> get currentAppointments {
    return selectedStatus == AppointmentStatus.upcoming
        ? upcomingAppointments
        : completedAppointments;
  }

  DoctorArchiveState copyWith({
    AppointmentStatus? selectedStatus,
    List<AppointmentResponse>? upcomingAppointments,
    List<AppointmentResponse>? completedAppointments,
    bool? isLoading,
    bool? hasMore,
    int? currentPage,
  }) {
    return DoctorArchiveState(
      selectedStatus: selectedStatus ?? this.selectedStatus,
      upcomingAppointments: upcomingAppointments ?? this.upcomingAppointments,
      completedAppointments: completedAppointments ?? this.completedAppointments,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}