import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/payment/payment_event.dart';
import 'package:project1/business_logic/payment/payment_state.dart';
import 'package:project1/data/repositories/payment_repository.dart';
import '../../app/utils/async_runner.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final AsyncRunner _paymentRunner = AsyncRunner();

  PaymentBloc() : super(PaymentInitial()) {
    on<PayAppointment>(_onPayAppointment);
  }

  Future<void> _onPayAppointment(
    PayAppointment event,
    Emitter<PaymentState> emit,
  ) async {
    await _paymentRunner.run(
      task: (_) async {
        return await PaymentRepository.payAppointment(
          appointmentId: event.appointmentId,
        );
      },
      onStart: () {
        emit(PaymentLoading());
      },
      onSuccess: (response) {
        if (response.success == true) {
          emit(PaymentSuccess(message: response.message ?? 'تم الدفع بنجاح'));
        } else {
          emit(PaymentError(message: response.message ?? 'فشل في عملية الدفع'));
        }
      },
      onError: (error) {
        emit(PaymentError(message: error.toString()));
      },
    );
  }

  void cancelRequests() {
    _paymentRunner.cancel();
  }
}
