import 'package:flutter/material.dart';
import 'package:project1/app/enums/examination_section.dart';

final ValueNotifier<ExaminationSection> selectedSection =
    ValueNotifier(ExaminationSection.diagnosis);

class Examination {
  List<Widget> diagnoses = [];
  List<Widget> analyses = [];
  List<Widget> medicines = [];

  Examination();
}

final ValueNotifier<Examination> examination = ValueNotifier(Examination());
