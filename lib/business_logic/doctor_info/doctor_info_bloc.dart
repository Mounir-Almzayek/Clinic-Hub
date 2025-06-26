import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/utils/async_runner.dart';
import 'package:project1/business_logic/doctor_info/doctor_info_event.dart';
import 'package:project1/business_logic/doctor_info/doctor_info_state.dart';
import 'package:project1/data/models/doctor_response.dart';
import 'package:project1/data/repositories/doctor_info_repository.dart';

class DoctorInfoBloc extends Bloc<DoctorInfoEvent, DoctorInfoState> {
  final AsyncRunner<DoctorResponse> doctorInfoRunner = AsyncRunner();
  DoctorInfoBloc() : super(DoctorInfoInitial()) {
    on<LoadDoctorInfo>(_onLoad);
  }

  Future<void> _onLoad(
      LoadDoctorInfo event, Emitter<DoctorInfoState> emit) async {
    await doctorInfoRunner.run(
      task: (_) async {
        final specs = DoctorInfoRepository.getPatientInfo();
        return specs;
      },
      onStart: () {
        emit(DoctorInfoLoading());
      },
      onSuccess: (specs) {
        emit(DoctorInfoLoaded(specs));
      },
      onError: (err) => emit(DoctorInfoError(err.toString())),
    );
  }
}
