import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/utils/async_runner.dart';
import 'package:project1/business_logic/medication/medication_event.dart';
import 'package:project1/business_logic/medication/medication_state.dart';
import 'package:project1/data/models/medicine_response.dart';
import 'package:project1/data/repositories/daily_medical_info_repository.dart';

class MedicationBloc extends Bloc<MedicationEvent, MedicationState> {
  final AsyncRunner<List<MedicineResponse>> medicationRunner = AsyncRunner();

  MedicationBloc() : super(MedicationInitial()) {
    on<FetchMedication>(_onLoad);
   // on<ScheduleMedicationNotification>(_onScheduleNotification);
  }

  Future<void> _onLoad(
      FetchMedication event, Emitter<MedicationState> emit) async {
    await medicationRunner.run(
      task: (_) async {

        return DailyMedicalInfoRepository.getDailyMedicine();
      },
      onStart: () {
        if (state is MedicationLoaded) {
          emit(MedicationLoading((state as MedicationLoaded).med));
        } else {
          emit(MedicationLoading([]));
        }      },
      onSuccess: (specs) {
        emit(MedicationLoaded(specs));
      },
      onError: (err) {
        emit(MedicationError(err.toString()));
        },
    );
  }

  // void _onScheduleNotification(
  //     ScheduleMedicationNotification event, Emitter<MedicationState> emit) {
  //   final parts = event.scheduledTime.split(':');
  //   final now = DateTime.now();
  //   final scheduledDateTime = DateTime(
  //     now.year,
  //     now.month,
  //     now.day,
  //     int.parse(parts[0]),
  //     int.parse(parts[1]),
  //   );
  //
  //   LocalNotificationService.scheduleNotification(
  //     id: event.medicine.name.hashCode,
  //     title: "خذ الدوا",
  //     body: "حان وقت أخذ ${event.medicine.name}",
  //     scheduledTime: scheduledDateTime,
  //   );
  // }
}
