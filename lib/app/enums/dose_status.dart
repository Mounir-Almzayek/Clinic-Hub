enum DoseStatus {
  now,
  skipped,
  waiting,
}

String getLocalizedStatus(DoseStatus status, String langCode) {
  switch (langCode) {
    case 'ar':
      switch (status) {
        case DoseStatus.now:
          return 'الآن';
        case DoseStatus.skipped:
          return 'تم التخطي';
        case DoseStatus.waiting:
          return 'بالإنتظار';
      }
    case 'en':
    default:
      switch (status) {
        case DoseStatus.now:
          return 'Now';
        case DoseStatus.skipped:
          return 'Skipped';
        case DoseStatus.waiting:
          return 'Waiting';
      }
  }
}
