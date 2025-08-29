import 'package:intl/intl.dart';
import '../../app/enums/dose_status.dart';

class MedicineResponse {
  String name;
  int? id;
  int totalNumberOfDoses;
  int theNumberOfDosesTaken;
  String theDifferenceBetweenDoses;
  String? lastTimeTaken;

  String? expectedTime;
  DoseStatus? rawStatus;

  MedicineResponse({
    required this.name,
    required this.id,
    required this.totalNumberOfDoses,
    required this.theNumberOfDosesTaken,
    required this.theDifferenceBetweenDoses,
    this.lastTimeTaken,
    this.expectedTime,
    this.rawStatus,
  });

  factory MedicineResponse.fromJson(Map<String, dynamic> json) =>
      MedicineResponse(
        name: json["medicine_name"],
        id: json["medicine_id"],
        totalNumberOfDoses: json["quantity"],
        theNumberOfDosesTaken: json["number_of_taken_doses"],
        theDifferenceBetweenDoses: json["rest_time"],
        lastTimeTaken: json["last_time_has_taken"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        "totalNumberOfDoses": totalNumberOfDoses,
        "TheNumberOfDosesTaken": theNumberOfDosesTaken,
        "TheDifferenceBetweenDoses": theDifferenceBetweenDoses,
        "LastTimeTaken": lastTimeTaken,
        "expectedTime": expectedTime,
        "rawStatus": rawStatus?.name,
      };

  List<String> getDoseTimesForDay() {
    List<String> doseTimes = [];
    int intervalHours = int.parse(theDifferenceBetweenDoses);

    // عدد الجرعات المتبقية
    int remainingDoses = totalNumberOfDoses - theNumberOfDosesTaken;
    if (remainingDoses <= 0) return doseTimes;

    // نسخة مؤقتة من lastTimeTaken أو الآن
    DateTime now = DateTime.now();
    print(lastTimeTaken);
    DateTime lastTakenTemp =
        lastTimeTaken != "لم يأخذ أي جرعة بعد" && lastTimeTaken != null
            ? DateTime.parse(lastTimeTaken!)
            : now;

    DateTime nextDoseTime = lastTakenTemp;

    for (int i = 0; i < remainingDoses; i++) {
      if (nextDoseTime.day != now.day) break;
      doseTimes.add(DateFormat('HH:mm', 'en').format(nextDoseTime));
      nextDoseTime = nextDoseTime.add(Duration(hours: intervalHours));
    }
    print(doseTimes);
    return doseTimes;
  }

  /// حساب كل الجرعات اليومية وحالاتها
  List<MedicineResponse> processedMeds() {
    List<MedicineResponse> result = [];
    List<String> doseTimes = getDoseTimesForDay();
    DateTime now = DateTime.now();
    int currentMinutesNow = now.hour * 60 + now.minute;

    bool skippedOccurred = false;
    int delayMinutes = 0;

    for (int i = 0; i < doseTimes.length; i++) {
      DateTime doseDt = DateFormat('HH:mm', 'en').parse(doseTimes[i]);
      int expectedMinutes = doseDt.hour * 60 + doseDt.minute + delayMinutes;

      DoseStatus status;

      if (skippedOccurred) {
        status = DoseStatus.waiting;
      } else if (lastTimeTaken == "لم يأخذ أي جرعة بعد") {
        if (expectedMinutes == currentMinutesNow) {
          status = DoseStatus.now;
        } else if (expectedMinutes < currentMinutesNow) {
          status = DoseStatus.skipped;
          delayMinutes += currentMinutesNow - expectedMinutes;
          skippedOccurred = true;
        } else {
          status = DoseStatus.waiting;
        }
      } else {
        if (expectedMinutes < currentMinutesNow) {
          status = DoseStatus.skipped;
          delayMinutes += currentMinutesNow - expectedMinutes;
          skippedOccurred = true;
        } else {
          status = DoseStatus.waiting;
        }
      }

      result.add(MedicineResponse(
        name: name,
        id: id,
        totalNumberOfDoses: totalNumberOfDoses,
        theNumberOfDosesTaken: theNumberOfDosesTaken,
        theDifferenceBetweenDoses: theDifferenceBetweenDoses,
        lastTimeTaken: lastTimeTaken,
        expectedTime: DateFormat('HH:mm', 'en').format(DateTime(now.year,
            now.month, now.day, expectedMinutes ~/ 60, expectedMinutes % 60)),
        rawStatus: status,
      ));
    }

    return result;
  }
}
