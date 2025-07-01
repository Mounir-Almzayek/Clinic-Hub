import 'package:intl/intl.dart';

import '../../app/enums/dose_status.dart';

class MedicineResponse {
  String name;
  int totalNumberOfDoses;
  int theNumberOfDosesTaken;
  String theDifferenceBetweenDoses;
  String? lastTimeTaken;

  MedicineResponse({
    required this.name,
    required this.totalNumberOfDoses,
    required this.theNumberOfDosesTaken,
    required this.theDifferenceBetweenDoses,
    required this.lastTimeTaken,
  });

  factory MedicineResponse.fromJson(Map<String, dynamic> json) =>
      MedicineResponse(
        name: json["name"],
        totalNumberOfDoses: json["totalNumberOfDoses"],
        theNumberOfDosesTaken: json["TheNumberOfDosesTaken"],
        theDifferenceBetweenDoses: json["TheDifferenceBetweenDoses"],
        lastTimeTaken: json["LastTimeTaken"],
      );

  Map<String, dynamic> toJson() => {
    "name": name,
    "totalNumberOfDoses": totalNumberOfDoses,
    "TheNumberOfDosesTaken": theNumberOfDosesTaken,
    "TheDifferenceBetweenDoses": theDifferenceBetweenDoses,
    "LastTimeTaken": lastTimeTaken,
  };

  List<String> getDoseTimesForDay() {
    List<String> doseTimes = [];
    int current;
    DateTime now = DateTime.now();

    theDifferenceBetweenDoses = theDifferenceBetweenDoses.trim();
    final diffParts = theDifferenceBetweenDoses.split(':');
    int intervalMinutes =
        int.parse(diffParts[0]) * 60 + int.parse(diffParts[1]);

    if (lastTimeTaken == null) {
      current = now.hour * 60 + now.minute;
    } else {
      lastTimeTaken = lastTimeTaken!.trim();
      DateTime lastTime = DateFormat('HH:mm', 'en').parse(lastTimeTaken!);
      current = lastTime.hour * 60 + lastTime.minute + intervalMinutes;
    }

    while (current < 1440) {
      int hour = current ~/ 60;
      int minute = current % 60;
      final dt = DateTime(2025, 11, 11, hour, minute); // تاريخ وهمي
      final formatted = DateFormat('HH:mm', 'en').format(dt);
      doseTimes.add(formatted);
      current += intervalMinutes;
    }

    return doseTimes;
  }

  List<Map<String, dynamic>> processedMedsWithLang(String langCode) {
    List<Map<String, dynamic>> result = [];
    List<String> expectedTime = getDoseTimesForDay();

    List<int> originalExpectedMinutes = expectedTime.map((t) {
      DateTime dt = DateFormat('HH:mm', 'en').parse(t);
      return dt.hour * 60 + dt.minute;
    }).toList();

    int delayMinutes = 0;
    bool skippedOccurred = false;

    DateTime now = DateTime.now();
    int currentMinutesNow = now.hour * 60 + now.minute;

    for (int i = 0; i < originalExpectedMinutes.length; i++) {
      int currentDoseOriginalExpectedMin = originalExpectedMinutes[i];
      int adjustedExpectedMin = currentDoseOriginalExpectedMin + delayMinutes;

      if (adjustedExpectedMin >= 1440) continue;

      int hours = adjustedExpectedMin ~/ 60;
      int minutes = adjustedExpectedMin % 60;
      final dtAdjusted = DateTime(2025, 11, 11, hours, minutes);
      String expectedTimeStr = DateFormat('HH:mm', 'en').format(dtAdjusted);

      DoseStatus status;

      if (skippedOccurred) {
        status = DoseStatus.waiting;
      } else if (lastTimeTaken == null) {
        if (adjustedExpectedMin == currentMinutesNow) {
          status = DoseStatus.now;
        } else if (adjustedExpectedMin < currentMinutesNow) {
          status = DoseStatus.skipped;
          delayMinutes += currentMinutesNow - adjustedExpectedMin;
          skippedOccurred = true;
        } else {
          status = DoseStatus.waiting;
        }
      } else {
        if (adjustedExpectedMin < currentMinutesNow) {
          status = DoseStatus.skipped;
          delayMinutes += currentMinutesNow - adjustedExpectedMin;
          skippedOccurred = true;
        } else {
          status = DoseStatus.waiting;
        }
      }

      result.add({
        "name": name,
        "expectedTime": expectedTimeStr,
        "status": getLocalizedStatus(status, langCode),
        "rawStatus": status.name, // يمكن استخدامه داخلياً للمقارنة المنطقية
      });
    }

    return result;
  }
}
