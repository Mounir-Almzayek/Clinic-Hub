import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorQrScanCubit extends Cubit<String?> {
  DoctorQrScanCubit() : super(null);

  void setScannedQrCode(String qrCode) {
    emit(qrCode);
  }

  void clearQrCode() {
    emit(null);
  }
}
