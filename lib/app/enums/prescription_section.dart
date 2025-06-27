enum PrescriptionSection { diagnosis, analysis, medicine }

PrescriptionSection getSectionByIndex(int index) {
  switch (index) {
    case 0:
      return PrescriptionSection.diagnosis;
    case 1:
      return PrescriptionSection.analysis;
    case 2:
      return PrescriptionSection.medicine;
    default:
      return PrescriptionSection.diagnosis;
  }
}
