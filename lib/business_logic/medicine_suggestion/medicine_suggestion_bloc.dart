import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:project1/data/models/medicine_suggestion_response.dart';
import 'package:project1/data/repositories/medicine_suggestion_repository.dart';
import 'package:project1/data/repositories/medicine_add_repository.dart';
import '../../app/utils/async_runner.dart';
part 'medicine_suggestion_event.dart';
part 'medicine_suggestion_state.dart';

class MedicineSuggestionBloc
    extends Bloc<MedicineSuggestionEvent, MedicineSuggestionState> {
  final AsyncRunner<List<MedicineSuggestionResponse>> suggestionRunner =
      AsyncRunner();
  final AsyncRunner<MedicineSuggestionResponse> addRunner = AsyncRunner();

  MedicineSuggestionBloc() : super(const MedicineSuggestionState()) {
    on<MedicineSuggestionQueryChanged>(_onQueryChanged);
    on<MedicineSuggestionAddRequested>(_onAddRequested);
  }

  Future<void> _onQueryChanged(MedicineSuggestionQueryChanged event,
      Emitter<MedicineSuggestionState> emit) async {
    await suggestionRunner.run(
      task: (_) async {
        return await MedicineSuggestionRepository.getSuggestions(event.query);
      },
      onStart: () {
        emit(state.copyWith(status: MedicineSuggestionStatus.loading));
      },
      onSuccess: (suggestions) {
        emit(state.copyWith(
          status: MedicineSuggestionStatus.loaded,
          suggestions: suggestions,
        ));
      },
      onError: (error) {
        emit(state.copyWith(
            status: MedicineSuggestionStatus.failure, error: error.toString()));
      },
    );
  }

  Future<void> _onAddRequested(MedicineSuggestionAddRequested event,
      Emitter<MedicineSuggestionState> emit) async {
    await addRunner.run(
      task: (_) async {
        return await MedicineAddRepository.addMedicine(event.name);
      },
      onStart: () {
        emit(state.copyWith(status: MedicineSuggestionStatus.adding));
      },
      onSuccess: (newMedicine) {
        emit(state.copyWith(
          status: MedicineSuggestionStatus.added,
          addedMedicine: newMedicine,
        ));
      },
      onError: (error) {
        emit(state.copyWith(
            status: MedicineSuggestionStatus.failure, error: error.toString()));
      },
    );
  }
}
