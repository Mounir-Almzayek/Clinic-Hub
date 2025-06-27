import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:project1/data/models/medicine_suggestion_response.dart';
import 'package:project1/data/repositories/medicine_suggestion_repository.dart';
import 'package:project1/data/repositories/medicine_add_repository.dart';
part 'medicine_suggestion_event.dart';
part 'medicine_suggestion_state.dart';

class MedicineSuggestionBloc
    extends Bloc<MedicineSuggestionEvent, MedicineSuggestionState> {
  MedicineSuggestionBloc() : super(const MedicineSuggestionState()) {
    on<MedicineSuggestionQueryChanged>(_onQueryChanged);
    on<MedicineSuggestionAddRequested>(_onAddRequested);
  }

  Future<void> _onQueryChanged(MedicineSuggestionQueryChanged event,
      Emitter<MedicineSuggestionState> emit) async {
    emit(state.copyWith(status: MedicineSuggestionStatus.loading));
    try {
      final suggestions =
          await MedicineSuggestionRepository.getSuggestions(event.query);
      emit(state.copyWith(
        status: MedicineSuggestionStatus.loaded,
        suggestions: suggestions,
      ));
    } catch (e) {
      emit(state.copyWith(
          status: MedicineSuggestionStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onAddRequested(MedicineSuggestionAddRequested event,
      Emitter<MedicineSuggestionState> emit) async {
    emit(state.copyWith(status: MedicineSuggestionStatus.adding));
    try {
      await MedicineAddRepository.addMedicine(event.name);
      emit(state.copyWith(status: MedicineSuggestionStatus.added));
    } catch (e) {
      emit(state.copyWith(
          status: MedicineSuggestionStatus.failure, error: e.toString()));
    }
  }
}
