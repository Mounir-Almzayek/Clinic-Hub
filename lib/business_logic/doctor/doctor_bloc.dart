import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/doctors_response.dart';
import '../../data/models/speciality_response.dart';
import 'doctor_event.dart';
import 'doctor_state.dart';
import '../../data/repositories/doctor_repository.dart';

class DoctorBloc extends Bloc<DoctorEvent, DoctorState> {
  final AsyncRunner<List<DoctorsResponse>> doctorRunner = AsyncRunner();

  DoctorBloc() : super(DoctorInitial()) {
    on<LoadDoctorsBySpeciality>(_onLoadBySpec);
    on<SearchDoctors>(_onSearch);
  }

  Future<void> _onLoadBySpec(
      LoadDoctorsBySpeciality event, Emitter<DoctorState> emit) async {
    await doctorRunner.run(
      onStart: () {
        emit(DoctorLoading());
      },
      task: (_) async {
        return await DoctorRepository.getDoctors(
            specialityId: int.parse(event.speciality.id));
      },
      onSuccess: (docs) => emit(DoctorsLoaded(docs)),
      onError: (err) => emit(DoctorError(err.toString())),
    );
  }

  Future<void> _onSearch(SearchDoctors event, Emitter<DoctorState> emit) async {
    emit(DoctorLoading());
    await doctorRunner.run(
      task: (_) async {
        return <DoctorsResponse>[];
      },
      onSuccess: (results) => emit(DoctorSearchResults(results)),
      onError: (err) => emit(DoctorError(err.toString())),
    );
  }
}
