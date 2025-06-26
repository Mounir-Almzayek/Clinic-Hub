class AvailableDay {
  final DateTime date;
  final bool isAvailable;
  final bool isSelected;

  AvailableDay({
    required this.date,
    required this.isAvailable,
    this.isSelected = false,
  });

  factory AvailableDay.fromJson(Map<String, dynamic> json) {
    return AvailableDay(
      date: DateTime.parse(json['date']),
      isAvailable: json['isAvailable'],
      isSelected: json['isSelected'] ?? false,
    );
  }

  AvailableDay copyWith({DateTime? date, bool? isAvailable, bool? isSelected}) {
    return AvailableDay(
      date: date ?? this.date,
      isAvailable: isAvailable ?? this.isAvailable,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
