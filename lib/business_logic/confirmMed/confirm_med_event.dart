import 'package:project1/data/models/medicine_response.dart';

abstract class ConfirmMedEvent {}

class ConfirmMed extends ConfirmMedEvent{
   final MedicineResponse med;
   final String notificationTitle;
   final String notificationBody;
  ConfirmMed(this.med,
      this.notificationTitle,
      this.notificationBody,);
}