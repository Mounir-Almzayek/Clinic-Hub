import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/enums/gender.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/api_response.dart';
import '../../data/models/fill_data_request.dart';
import '../../data/repositories/auth_local_repository.dart';
import '../../data/repositories/auth_remote_repository.dart';
import 'fill_data_event.dart';
import 'fill_data_state.dart';

class FillDataBloc extends Bloc<FillDataEvent, FillDataState> {
  final AsyncRunner<ApiResponse> fillDataRunner = AsyncRunner();

  FillDataBloc()
      : super(
          FillDataInitial(
            request: FillDataRequest(
              firstName: '',
              middleName: '',
              lastName: '',
              motherName: '',
              birthdate: '',
              nationalNumber: '',
              gender: Gender.male,
            ),
          ),
        ) {
    on<SetFirstName>(_onSetFirstName);
    on<SetMiddleName>(_onSetMiddleName);
    on<SetLastName>(_onSetLastName);
    on<SetMotherName>(_onSetMotherName);
    on<SetBirthdate>(_onSetBirthdate);
    on<SetNationalNumber>(_onSetNationalNumber);
    on<SetGender>(_onSetGender);
    on<SendFillDataRequest>(_onSendFillDataRequest);
    on<ResetState>((event, emit) {
      emit(
        FillDataInitial(
          request: FillDataRequest(
            firstName: event.firstName,
            middleName: event.middleName,
            lastName: event.lastName,
            motherName: event.motherName,
            birthdate: event.birthdate,
            nationalNumber: event.nationalNumber,
            gender: event.gender,
          ),
        ),
      );
    });
  }

  void _onSetFirstName(SetFirstName event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    emit(FillDataInitial(
      request: currentState.request.copyWith(firstName: event.firstName),
    ));
  }

  void _onSetMiddleName(SetMiddleName event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    emit(FillDataInitial(
      request: currentState.request.copyWith(middleName: event.middleName),
    ));
  }

  void _onSetLastName(SetLastName event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    emit(FillDataInitial(
      request: currentState.request.copyWith(lastName: event.lastName),
    ));
  }

  void _onSetMotherName(SetMotherName event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    emit(FillDataInitial(
      request: currentState.request.copyWith(motherName: event.motherName),
    ));
  }

  void _onSetBirthdate(SetBirthdate event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    emit(FillDataInitial(
      request: currentState.request.copyWith(birthdate: event.birthdate),
    ));
  }

  void _onSetNationalNumber(
      SetNationalNumber event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    emit(FillDataInitial(
      request:
          currentState.request.copyWith(nationalNumber: event.nationalNumber),
    ));
  }

  void _onSetGender(SetGender event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    emit(FillDataInitial(
      request: currentState.request.copyWith(gender: event.gender),
    ));
  }

  Future<void> _onSendFillDataRequest(
    SendFillDataRequest event,
    Emitter<FillDataState> emit,
  ) async {
    await fillDataRunner.run(
      task: (_) async {
        return await AuthRemoteRepository.fillData(
          fillDataRequest: event.request,
        );
      },
      onStart: () {
        emit(FillDataLoading());
      },
      onSuccess: (response) {
        AuthLocalRepository.setFilledData(
          true,
        );

        emit(FillDataSuccess(message: response.message.toString()));
      },
      onError: (error) {
        emit(FillDataFailure(error: error.toString()));
      },
    );
  }
}
