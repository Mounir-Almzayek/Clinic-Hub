import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:project1/data/models/examination_request.dart';
import '../../data/models/diagnosis_request.dart';
import '../../data/models/analysis_request.dart';
import '../../data/models/medicine_request.dart';
import 'package:project1/data/repositories/examination_repository.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/api_response.dart';

part 'examination_event.dart';
part 'examination_state.dart';

class ExaminationBloc extends Bloc<ExaminationEvent, ExaminationState> {
  final AsyncRunner<ApiResponse> examinationRunner = AsyncRunner();

  ExaminationBloc()
      : super(ExaminationState(
          examination: ExaminationRequest(
            patientId: 0,
            diagnoses: const [],
            analyses: const [],
            medicines: const [],
          ),
          status: ExaminationStatus.initial,
        )) {
    on<SetPatientId>((event, emit) {
      emit(state.copyWith(
        examination: state.examination.copyWith(patientId: event.patientId),
      ));
    });
    on<SetSessionId>((event, emit) {
      emit(state.copyWith(
        examination: state.examination.copyWith(sessionId: event.sessionId),
      ));
    });
    on<AddDiagnosis>((event, emit) {
      emit(state.copyWith(
        examination: state.examination.copyWith(
          diagnoses: List.from(state.examination.diagnoses)
            ..add(event.diagnosis),
        ),
      ));
    });
    on<RemoveDiagnosis>((event, emit) {
      emit(state.copyWith(
        examination: state.examination.copyWith(
          diagnoses: List.from(state.examination.diagnoses)
            ..removeAt(event.index),
        ),
      ));
    });
    on<UpdateDiagnosis>((event, emit) {
      final updated = List<DiagnosisRequest>.from(state.examination.diagnoses);
      updated[event.index] = event.diagnosis;
      emit(state.copyWith(
        examination: state.examination.copyWith(diagnoses: updated),
      ));
    });
    on<AddAnalysis>((event, emit) {
      emit(state.copyWith(
        examination: state.examination.copyWith(
          analyses: List.from(state.examination.analyses)..add(event.analysis),
        ),
      ));
    });
    on<RemoveAnalysis>((event, emit) {
      emit(state.copyWith(
        examination: state.examination.copyWith(
          analyses: List.from(state.examination.analyses)
            ..removeAt(event.index),
        ),
      ));
    });
    on<UpdateAnalysis>((event, emit) {
      final updated = List<AnalysisRequest>.from(state.examination.analyses);
      updated[event.index] = event.analysis;
      emit(state.copyWith(
        examination: state.examination.copyWith(analyses: updated),
      ));
    });
    on<AddMedicine>((event, emit) {
      emit(state.copyWith(
        examination: state.examination.copyWith(
          medicines: List.from(state.examination.medicines)
            ..add(event.medicine),
        ),
      ));
    });
    on<RemoveMedicine>((event, emit) {
      emit(state.copyWith(
        examination: state.examination.copyWith(
          medicines: List.from(state.examination.medicines)
            ..removeAt(event.index),
        ),
      ));
    });
    on<UpdateMedicine>((event, emit) {
      final updated = List<MedicineRequest>.from(state.examination.medicines);
      updated[event.index] = event.medicine;
      emit(state.copyWith(
        examination: state.examination.copyWith(medicines: updated),
      ));
    });
    on<SubmitExamination>((event, emit) async {
      await examinationRunner.run(
        task: (_) async {
          return await ExaminationRepository.addExamination(state.examination);
        },
        onStart: () {
          emit(state.copyWith(
              status: ExaminationStatus.loading, errorMessage: null));
        },
        onSuccess: (response) async {
          emit(state.copyWith(
              status: ExaminationStatus.success, errorMessage: null));
        },
        onError: (error) {
          emit(state.copyWith(
              status: ExaminationStatus.failure,
              errorMessage: error.toString()));
        },
      );
    });
    on<ResetExamination>((event, emit) {
      emit(ExaminationState(
        examination: ExaminationRequest(
          patientId: 0,
          diagnoses: const [],
          analyses: const [],
          medicines: const [],
        ),
        status: ExaminationStatus.initial,
      ));
    });
  }
}
