import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/utils/async_runner.dart';
import 'package:project1/business_logic/medical_record/medical_record_event.dart';
import 'package:project1/business_logic/medical_record/medical_record_state.dart';
import 'package:project1/data/models/medical_record_response.dart';
import 'package:project1/data/repositories/medical_record_repository.dart';

class MedicalRecordBloc extends Bloc<MedicalRecordEvent, MedicalRecordState> {
  final AsyncRunner<MedicalRecordResponse> runner = AsyncRunner();

  MedicalRecordBloc() : super(MedicalRecordInitial()) {
    on<LoadMedicalRecord>(_onLoad);
  }

  Future<void> _onLoad(
      LoadMedicalRecord event, Emitter<MedicalRecordState> emit) async {
    await runner.run(
      task: (_) async {
        final record = await MedicalRecordRepository.getMedicalRecord(
          event.patientId.toString(),
        );
        return record;
      },
      onStart: () => emit(MedicalRecordLoading()),
      onSuccess: (record) => emit(MedicalRecordLoaded(record)),
      onError: (err) => emit(MedicalRecordError(err.toString())),
    );
  }
}
