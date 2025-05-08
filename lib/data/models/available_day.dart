class AvailableDay {
  final DateTime date;
  final bool isSelected;

  AvailableDay({required this.date, this.isSelected = false});

  AvailableDay copyWith({DateTime? date, bool? isSelected}) {
    return AvailableDay(
      date: date ?? this.date,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}