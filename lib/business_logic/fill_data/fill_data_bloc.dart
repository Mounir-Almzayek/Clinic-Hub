import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/enums/gender.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/api_response.dart';
import '../../data/models/fill_data_request.dart';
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
            firstName: '',
            middleName: '',
            lastName: '',
            motherName: '',
            birthdate: '',
            nationalNumber: '',
            gender: Gender.male,
          ),
        ),
      );
    });
  }

  void _onSetFirstName(SetFirstName event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    currentState.request.setFirstName = event.firstName;
    emit(FillDataInitial(
      request: currentState.request,
    ));
  }

  void _onSetMiddleName(SetMiddleName event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    currentState.request.setMiddleName = event.middleName;
    emit(FillDataInitial(
      request: currentState.request,
    ));
  }

  void _onSetLastName(SetLastName event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    currentState.request.setLastName = event.lastName;
    emit(FillDataInitial(
      request: currentState.request,
    ));
  }

  void _onSetMotherName(SetMotherName event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    currentState.request.setMotherName = event.motherName;
    emit(FillDataInitial(
      request: currentState.request,
    ));
  }

  void _onSetBirthdate(SetBirthdate event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    currentState.request.setBirthdate = event.birthdate;
    emit(FillDataInitial(
      request: currentState.request,
    ));
  }

  void _onSetNationalNumber(
      SetNationalNumber event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    currentState.request.setNationalNumber = event.nationalNumber;
    emit(FillDataInitial(
      request: currentState.request,
    ));
  }

  void _onSetGender(SetGender event, Emitter<FillDataState> emit) {
    final currentState = state as FillDataInitial;
    currentState.request.setGender = event.gender;
    emit(FillDataInitial(
      request: currentState.request,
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
        emit(FillDataSuccess(message: response.message.toString()));
      },
      onError: (error) {
        emit(FillDataFailure(error: error.toString()));
      },
    );
  }
}
