import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/utils/async_runner.dart';
import 'package:project1/business_logic/medication/medication_event.dart';
import 'package:project1/business_logic/medication/medication_state.dart';
import 'package:project1/data/models/medicine_response.dart';

class MedicationBloc extends Bloc<MedicationEvent, MedicationState> {
  final AsyncRunner<List<MedicineResponse>> medicationRunner = AsyncRunner();

  final List<MedicineResponse> jsonResponse = [
    MedicineResponse(
        name: "GRIPPE STOP",
        totalNumberOfDoses: 25,
        theNumberOfDosesTaken: 5,
        theDifferenceBetweenDoses: "05:00",
        lastTimeTaken: null),
    MedicineResponse(
        name: "DE-HISTAMINE",
        totalNumberOfDoses: 30,
        theNumberOfDosesTaken: 7,
        theDifferenceBetweenDoses: "06:00",
        lastTimeTaken: "03:00"),
    MedicineResponse(
        name: "PANADOL",
        totalNumberOfDoses: 20,
        theNumberOfDosesTaken: 8,
        theDifferenceBetweenDoses: "08:00",
        lastTimeTaken: "13:00"),
  ];

  MedicationBloc() : super(MedicationInitial()) {
    on<FetchMedication>(_onLoad);
  }

  Future<void> _onLoad(
      FetchMedication event, Emitter<MedicationState> emit) async {
    await medicationRunner.run(
      task: (_) async {
        await Future.delayed(const Duration(milliseconds: 500));

        final specs = jsonResponse;
        return specs;
      },
      onStart: () {
        emit(MedicationLoading());
      },
      onSuccess: (specs) => emit(MedicationLoaded(specs)),
      onError: (err) => emit(MedicationError(err.toString())),
    );
  }
}

