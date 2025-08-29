import '../../app/enums/appointment_status.dart';
import '../../data/models/appointment_response.dart';

class UserArchiveState {
  final AppointmentStatus selectedStatus;
  final List<AppointmentResponse> upcomingAppointments;
  final List<AppointmentResponse> completedAppointments;
  final bool isLoading;
  final bool isCancelling;
  final bool hasMore;
  final int currentPage;
  final String? cancelMessage;
  final bool showCancelMessage;

  UserArchiveState({
    required this.selectedStatus,
    required this.upcomingAppointments,
    required this.completedAppointments,
    required this.isLoading,
    required this.isCancelling,
    required this.hasMore,
    required this.currentPage,
    this.cancelMessage,
    this.showCancelMessage = false,
  });

  factory UserArchiveState.initial() {
    return UserArchiveState(
      selectedStatus: AppointmentStatus.upcoming,
      upcomingAppointments: [],
      completedAppointments: [],
      isLoading: false,
      isCancelling: false,
      hasMore: true,
      currentPage: 1,
      cancelMessage: null,
      showCancelMessage: false,
    );
  }

  List<AppointmentResponse> get currentAppointments {
    return selectedStatus == AppointmentStatus.upcoming
        ? upcomingAppointments
        : completedAppointments;
  }

  UserArchiveState copyWith({
    AppointmentStatus? selectedStatus,
    List<AppointmentResponse>? upcomingAppointments,
    List<AppointmentResponse>? completedAppointments,
    bool? isLoading,
    bool? isCancelling,
    bool? hasMore,
    int? currentPage,
    String? cancelMessage,
    bool? showCancelMessage,
  }) {
    return UserArchiveState(
      selectedStatus: selectedStatus ?? this.selectedStatus,
      upcomingAppointments: upcomingAppointments ?? this.upcomingAppointments,
      completedAppointments:
          completedAppointments ?? this.completedAppointments,
      isLoading: isLoading ?? this.isLoading,
      isCancelling: isCancelling ?? this.isCancelling,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      cancelMessage: cancelMessage ?? this.cancelMessage,
      showCancelMessage: showCancelMessage ?? this.showCancelMessage,
    );
  }
}
