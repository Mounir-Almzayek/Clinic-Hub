import '../../data/models/fill_data_request.dart';

abstract class FillDataState {}

class FillDataInitial extends FillDataState {
  final FillDataRequest request;

  FillDataInitial({
    required this.request,
  });
}

class FillDataLoading extends FillDataState {}

class FillDataSuccess extends FillDataState {
  final String message;

  FillDataSuccess({
    required this.message,
  });
}

class FillDataFailure extends FillDataState {
  final String error;

  FillDataFailure({
    required this.error,
  });
}
