import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/service/local_notification_service.dart';
import 'package:project1/app/utils/async_runner.dart';
import 'package:project1/business_logic/confirmMed/confirm_med_event.dart';
import 'package:project1/business_logic/confirmMed/confirm_med_state.dart';
import 'package:project1/data/models/api_response.dart';
import 'package:project1/data/repositories/daily_medical_info_repository.dart';

class ConfirmMedBloc extends Bloc<ConfirmMedEvent, ConfirmMedState> {
  final AsyncRunner<ApiResponse> confirmMedRunner = AsyncRunner();
  ConfirmMedBloc() : super(ConfirmMedInitial()) {
    on<ConfirmMed>(_onLoad);
  }

  Future<void> _onLoad(ConfirmMed event, Emitter<ConfirmMedState> emit) async {
    await confirmMedRunner.run(
      task: (_) async {
        return DailyMedicalInfoRepository.confirmTaken(id: event.med.id!);
      },
      onStart: () {
        emit(ConfirmMedLoading());
      },
      onSuccess: (_) {
        emit(ConfirmMedLoaded());

        if (event.med.totalNumberOfDoses <=
            event.med.theNumberOfDosesTaken + 1) {
          final String hoursStr =
              event.med.theDifferenceBetweenDoses;

          final int hoursToAdd = int.tryParse(hoursStr) ?? 0;

          final DateTime scheduledTime =
              DateTime.now().add(Duration(hours: hoursToAdd));

          LocalNotificationService.scheduleNotification(
            id: event.med.id!,
            title: event.notificationTitle,
            body: event.notificationBody ,
            scheduledTime: scheduledTime,
          );
        }
      },
      onError: (err) => emit(ConfirmMedError(err.toString())),
    );
  }
}
