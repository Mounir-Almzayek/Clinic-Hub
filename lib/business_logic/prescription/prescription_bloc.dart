import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/prescription_request.dart';
import '../../data/models/diagnosis_request.dart';
import '../../data/models/analysis_request.dart';
import '../../data/models/medicine_request.dart';
part 'prescription_event.dart';
part 'prescription_state.dart';

class PrescriptionBloc extends Bloc<PrescriptionEvent, PrescriptionState> {
  PrescriptionBloc()
      : super(PrescriptionState(
          prescription: PrescriptionRequest(
            patientId: '',
            diagnoses: const [],
            analyses: const [],
            medicines: const [],
          ),
          status: PrescriptionStatus.initial,
        )) {
    on<SetPatientId>((event, emit) {
      emit(state.copyWith(
        prescription: state.prescription.copyWith(patientId: event.patientId),
      ));
    });
    on<AddDiagnosis>((event, emit) {
      emit(state.copyWith(
        prescription: state.prescription.copyWith(
          diagnoses: List.from(state.prescription.diagnoses)
            ..add(event.diagnosis),
        ),
      ));
    });
    on<RemoveDiagnosis>((event, emit) {
      emit(state.copyWith(
        prescription: state.prescription.copyWith(
          diagnoses: List.from(state.prescription.diagnoses)
            ..removeAt(event.index),
        ),
      ));
    });
    on<UpdateDiagnosis>((event, emit) {
      final updated = List<DiagnosisRequest>.from(state.prescription.diagnoses);
      updated[event.index] = event.diagnosis;
      emit(state.copyWith(
        prescription: state.prescription.copyWith(diagnoses: updated),
      ));
    });
    on<AddAnalysis>((event, emit) {
      emit(state.copyWith(
        prescription: state.prescription.copyWith(
          analyses: List.from(state.prescription.analyses)..add(event.analysis),
        ),
      ));
    });
    on<RemoveAnalysis>((event, emit) {
      emit(state.copyWith(
        prescription: state.prescription.copyWith(
          analyses: List.from(state.prescription.analyses)
            ..removeAt(event.index),
        ),
      ));
    });
    on<UpdateAnalysis>((event, emit) {
      final updated = List<AnalysisRequest>.from(state.prescription.analyses);
      updated[event.index] = event.analysis;
      emit(state.copyWith(
        prescription: state.prescription.copyWith(analyses: updated),
      ));
    });
    on<AddMedicine>((event, emit) {
      emit(state.copyWith(
        prescription: state.prescription.copyWith(
          medicines: List.from(state.prescription.medicines)
            ..add(event.medicine),
        ),
      ));
    });
    on<RemoveMedicine>((event, emit) {
      emit(state.copyWith(
        prescription: state.prescription.copyWith(
          medicines: List.from(state.prescription.medicines)
            ..removeAt(event.index),
        ),
      ));
    });
    on<UpdateMedicine>((event, emit) {
      final updated = List<MedicineRequest>.from(state.prescription.medicines);
      updated[event.index] = event.medicine;
      emit(state.copyWith(
        prescription: state.prescription.copyWith(medicines: updated),
      ));
    });
    on<SubmitPrescription>((event, emit) async {
      emit(state.copyWith(status: PrescriptionStatus.loading));
      await Future.delayed(const Duration(seconds: 2)); // simulate API
      emit(state.copyWith(status: PrescriptionStatus.success));
    });
    on<ResetPrescription>((event, emit) {
      emit(PrescriptionState(
        prescription: PrescriptionRequest(
          patientId: '',
          diagnoses: const [],
          analyses: const [],
          medicines: const [],
        ),
        status: PrescriptionStatus.initial,
      ));
    });
  }
}
