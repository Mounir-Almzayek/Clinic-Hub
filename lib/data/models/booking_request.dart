class BookingRequest {
  final String doctorId;
  final DateTime date;
  final String? startTime;

  BookingRequest({
    required this.doctorId,
    DateTime? date,
    this.startTime,
  }) : date = date ?? DateTime.now();

  BookingRequest copyWith({
    String? doctorId,
    DateTime? date,
    String? startTime,
  }) {
    return BookingRequest(
      doctorId: doctorId ?? this.doctorId,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
    );
  }

  BookingRequest changeMonth(DateTime newDate) {
    return copyWith(date: newDate);
  }

  BookingRequest changeDay(int newDay) {
    return copyWith(
      date: DateTime(date.year, date.month, newDay),
    );
  }

  BookingRequest setStartTime(String newStartTime) {
    return copyWith(startTime: newStartTime);
  }

  Map<String, dynamic> toJson() {
    return {
      'doctor_id': doctorId,
      'date':
          "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
      'start_time': startTime,
    };
  }
}
