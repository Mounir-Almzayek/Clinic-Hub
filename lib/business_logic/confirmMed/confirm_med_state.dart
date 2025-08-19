
abstract class ConfirmMedState {}

class ConfirmMedInitial extends ConfirmMedState{}

class ConfirmMedLoading extends ConfirmMedState{}

class ConfirmMedLoaded extends ConfirmMedState{
  
}


class ConfirmMedError extends ConfirmMedState {
  final String message;
  ConfirmMedError(this.message);
}