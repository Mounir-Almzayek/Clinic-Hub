class AvailableHour {
  final bool available;
  final String start;
  final String end;
  final bool isSelected;

  AvailableHour({
    required this.available,
    required this.start,
    required this.end,
    this.isSelected = false,
  });

  factory AvailableHour.fromJson(Map<String, dynamic> json) {
    return AvailableHour(
      available: json['available'],
      start: json['start'],
      end: json['end'],
      isSelected: json['isSelected'] ?? false,
    );
  }

  AvailableHour copyWith({
    bool? available,
    String? start,
    String? end,
    bool? isSelected,
  }) {
    return AvailableHour(
      available: available ?? this.available,
      start: start ?? this.start,
      end: end ?? this.end,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
