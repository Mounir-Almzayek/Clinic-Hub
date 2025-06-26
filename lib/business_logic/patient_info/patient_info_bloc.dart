import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/utils/async_runner.dart';
import 'package:project1/business_logic/patient_info/patient_info_event.dart';
import 'package:project1/business_logic/patient_info/patient_info_state.dart';
import 'package:project1/data/models/patient_response.dart';
import 'package:project1/data/repositories/patient_info_repository.dart';

class PatientInfoBloc extends Bloc<PatientInfoEvent, PatientInfoState> {
  final AsyncRunner<PatientResponse> patientInfoRunner = AsyncRunner();
  PatientInfoBloc() : super(PatientInfoInitial()) {
    on<LoadPatientInfo>(_onLoad);
  }

  Future<void> _onLoad(
      LoadPatientInfo event, Emitter<PatientInfoState> emit) async {
    await patientInfoRunner.run(
      task: (_) async {
        final specs = PatientInfoRepository.getPatientInfo();
        return specs;
      },
      onStart: () {
        emit(PatientInfoLoading());
      },
      onSuccess: (specs) {
        emit(PatientInfoLoaded(specs));
      },
      onError: (err) => emit(PatientInfoError(err.toString())),
    );
  }
}
