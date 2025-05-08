class AvailableHour {
  final DateTime hour;
  final bool isSelected;

  AvailableHour({required this.hour, this.isSelected = false});

  AvailableHour copyWith({DateTime? hour, bool? isSelected}) {
    return AvailableHour(
      hour: hour ?? this.hour,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}