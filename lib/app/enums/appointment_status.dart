enum AppointmentStatus { upcoming, completed }

AppointmentStatus appointmentStatusIndex(int index) {
  switch (index) {
    case 0:
      return AppointmentStatus.upcoming;
    case 1:
    default:
      return AppointmentStatus.completed;
  }
}