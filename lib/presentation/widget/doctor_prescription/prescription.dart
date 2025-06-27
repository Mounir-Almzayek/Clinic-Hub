import 'package:flutter/material.dart';
import 'package:project1/app/enums/prescription_section.dart';

final ValueNotifier<PrescriptionSection> selectedSection =
    ValueNotifier(PrescriptionSection.diagnosis);

class Prescription {
  List<Widget> diagnoses = [];
  List<Widget> analyses = [];
  List<Widget> medicines = [];

  Prescription();
}

final ValueNotifier<Prescription> prescription = ValueNotifier(Prescription());
