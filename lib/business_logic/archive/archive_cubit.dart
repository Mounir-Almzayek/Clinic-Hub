import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/enums/appointment_status.dart';
import 'archive_state.dart';

// Cubit
class ArchiveCubit extends Cubit<ArchiveState> {
  ArchiveCubit() : super(ArchiveState.initial());

  void changeStatus(AppointmentStatus status) {
    emit(state.copyWith(selectedStatus: status));
  }
}
