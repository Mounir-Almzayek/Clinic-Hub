enum ExaminationSection { diagnosis, analysis, medicine }

ExaminationSection getSectionByIndex(int index) {
  switch (index) {
    case 0:
      return ExaminationSection.diagnosis;
    case 1:
      return ExaminationSection.analysis;
    case 2:
      return ExaminationSection.medicine;
    default:
      return ExaminationSection.diagnosis;
  }
}
