import '../../app/enums/appointment_status.dart';
import '../../data/models/appointment_response.dart';
import '../../data/models/recipe_response.dart';
import '../../data/models/diagnosis_response.dart';
import '../../data/models/analysis_response.dart';

class ArchiveState {
  final AppointmentStatus selectedStatus;
  final List<AppointmentResponse> upcomingAppointments;
  final List<AppointmentResponse> completedAppointments;

  ArchiveState({
    required this.selectedStatus,
    required this.upcomingAppointments,
    required this.completedAppointments,
  });

  factory ArchiveState.initial() {
    final mockRecipe = RecipeResponse(
      [DiagnosisResponse("صداع", "مؤقت")],
      [AnalysisResponse("تحليل دم")],
    );

    return ArchiveState(
      selectedStatus: AppointmentStatus.upcoming,
      upcomingAppointments: [
        AppointmentResponse(
          1,
          "د. أحمد محمد",
          "محمد علي",
          "2024-03-20 10:00",
          mockRecipe,
          "upcoming",
        ),
        AppointmentResponse(
          2,
          "د. سارة خالد",
          "محمد علي",
          "2024-03-22 14:30",
          mockRecipe,
          "upcoming",
        ),
      ],
      completedAppointments: [
        AppointmentResponse(
          3,
          "د. عمر حسن",
          "محمد علي",
          "2024-03-15 09:00",
          mockRecipe,
          "completed",
        ),
        AppointmentResponse(
          4,
          "د. ليلى أحمد",
          "محمد علي",
          "2024-03-10 11:30",
          mockRecipe,
          "completed",
        ),
      ],
    );
  }

  ArchiveState copyWith({
    AppointmentStatus? selectedStatus,
    List<AppointmentResponse>? upcomingAppointments,
    List<AppointmentResponse>? completedAppointments,
  }) {
    return ArchiveState(
      selectedStatus: selectedStatus ?? this.selectedStatus,
      upcomingAppointments: upcomingAppointments ?? this.upcomingAppointments,
      completedAppointments:
          completedAppointments ?? this.completedAppointments,
    );
  }

  List<AppointmentResponse> get currentAppointments {
    return selectedStatus == AppointmentStatus.upcoming
        ? upcomingAppointments
        : completedAppointments;
  }
}
