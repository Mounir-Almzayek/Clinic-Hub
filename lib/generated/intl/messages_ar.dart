// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ar';

  static String m0(medicineName) => "هل أنت متأكد أنك أخذت ${medicineName} ؟";

  static String m1(value) => "إضافة \"${value}\"";

  static String m2(doctor, date, time) =>
      "تم تأكيد موعدك مع الدكتور ${doctor} بتاريخ ${date} في الساعة ${time}.";

  static String m3(doctor, date, startTime, endTime, sessionCost) =>
      "تم تأكيد موعدك مع الدكتور ${doctor} بتاريخ ${date} من ${startTime} إلى ${endTime} بتكلفة ${sessionCost}\$.";

  static String m4(value) => "مرحبا ${value}!";

  static String m5(medicineName) => "حان وقت أخذ ${medicineName} ";

  static String m6(role) =>
      "أدخل رقم هاتفك المحمول لإكمال تسجيل الدخول كـ ${role}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "AreYouSure": m0,
    "Confirmation": MessageLookupByLibrary.simpleMessage("تأكيد أخذ الدواء!"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("حول"),
    "addNewMedicine": MessageLookupByLibrary.simpleMessage("إضافة دواء جديد"),
    "addValue": m1,
    "aiVoiceChat": MessageLookupByLibrary.simpleMessage("محادثة مع المساعد"),
    "analysis": MessageLookupByLibrary.simpleMessage("تحليل"),
    "analysisDescription": MessageLookupByLibrary.simpleMessage("وصف التحليل"),
    "appBarTitle": MessageLookupByLibrary.simpleMessage(
      "نحتاج بعض المعلومات عنك!",
    ),
    "appointmentConfirmed": m2,
    "appointmentConfirmedRange": m3,
    "arabic": MessageLookupByLibrary.simpleMessage("العربية"),
    "archive": MessageLookupByLibrary.simpleMessage("أرشيف"),
    "askPatientToOpenQr": MessageLookupByLibrary.simpleMessage(
      "اطلب من المريض فتح رمز QR الخاص بملفه الشخصي.",
    ),
    "availableBalance": MessageLookupByLibrary.simpleMessage("الرصيد المتاح"),
    "balance": MessageLookupByLibrary.simpleMessage("الرصيد"),
    "biography": MessageLookupByLibrary.simpleMessage("السيرة الذاتية"),
    "birthdate": MessageLookupByLibrary.simpleMessage("تاريخ الميلاد"),
    "book": MessageLookupByLibrary.simpleMessage("حجز"),
    "booking_success": MessageLookupByLibrary.simpleMessage("تم الحجز بنجاح"),
    "calendar": MessageLookupByLibrary.simpleMessage("التقويم"),
    "callUs": MessageLookupByLibrary.simpleMessage("اتصل بنا."),
    "cancelAppointmentConfirmation": MessageLookupByLibrary.simpleMessage(
      "هل تريد إلغاء موعدك؟",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("الفئات"),
    "changeImage": MessageLookupByLibrary.simpleMessage("تغيير الصورة"),
    "checkCode": MessageLookupByLibrary.simpleMessage("التحقق من الرمز"),
    "close": MessageLookupByLibrary.simpleMessage("إغلاق"),
    "complete": MessageLookupByLibrary.simpleMessage("المكتمل"),
    "completeProfile": MessageLookupByLibrary.simpleMessage(
      "الرجاء إكمال ملفك الشخصي",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("مكتمل"),
    "confirmed": MessageLookupByLibrary.simpleMessage("تم تأكيد أخذ الدواء ."),
    "congratulations": MessageLookupByLibrary.simpleMessage("تهانينا!"),
    "consultationDuration": MessageLookupByLibrary.simpleMessage(
      "مدة الاستشارة",
    ),
    "dailyReminders": MessageLookupByLibrary.simpleMessage("تذكير يومي"),
    "dark": MessageLookupByLibrary.simpleMessage("ليلي"),
    "diagnosis": MessageLookupByLibrary.simpleMessage("تشخيص"),
    "doctor": MessageLookupByLibrary.simpleMessage("طبيب"),
    "doctorDetail": MessageLookupByLibrary.simpleMessage("معلومات الطبيب"),
    "done": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "dose": MessageLookupByLibrary.simpleMessage("جرعة"),
    "drug": MessageLookupByLibrary.simpleMessage("دواء"),
    "english": MessageLookupByLibrary.simpleMessage("الانجليزية"),
    "enterAnalysisDescription": MessageLookupByLibrary.simpleMessage(
      "أدخل وصف التحليل",
    ),
    "enterAnalysisName": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم التحليل",
    ),
    "enterCode": MessageLookupByLibrary.simpleMessage("أدخل رمز التحقق"),
    "enterDiagnosisDescription": MessageLookupByLibrary.simpleMessage(
      "أدخل وصف التشخيص",
    ),
    "enterDiagnosisName": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم التشخيص",
    ),
    "enterDiagnosisType": MessageLookupByLibrary.simpleMessage(
      "أدخل نوع التشخيص",
    ),
    "enterFirstName": MessageLookupByLibrary.simpleMessage("أدخل الاسم الأول"),
    "enterLastName": MessageLookupByLibrary.simpleMessage("أدخل الاسم الأخير"),
    "enterMedicineDescription": MessageLookupByLibrary.simpleMessage(
      "أدخل وصف الدواء",
    ),
    "enterMedicineName": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم الدواء",
    ),
    "enterMiddleName": MessageLookupByLibrary.simpleMessage("أدخل اسم الأب"),
    "enterMothersName": MessageLookupByLibrary.simpleMessage("أدخل اسم الأم"),
    "enterNationalNumber": MessageLookupByLibrary.simpleMessage(
      "أدخل رقم الهوية",
    ),
    "escapeCounter": MessageLookupByLibrary.simpleMessage("زمن الجلسة"),
    "female": MessageLookupByLibrary.simpleMessage("انثى"),
    "findTopDoctor": MessageLookupByLibrary.simpleMessage(
      "لنبحث عن\nأفضل طبيب لك!",
    ),
    "firstName": MessageLookupByLibrary.simpleMessage("الاسم الأول"),
    "gender": MessageLookupByLibrary.simpleMessage("الجنس"),
    "hello": m4,
    "home": MessageLookupByLibrary.simpleMessage("رئيسية"),
    "hours": MessageLookupByLibrary.simpleMessage("ساعات"),
    "howCanIHelpYou": MessageLookupByLibrary.simpleMessage(
      "كيف يمكنني تقديم المساعدة",
    ),
    "imageUploadFailed": MessageLookupByLibrary.simpleMessage(
      "فشل في رفع الصورة",
    ),
    "imageUploaded": MessageLookupByLibrary.simpleMessage(
      "تم رفع الصورة بنجاح",
    ),
    "intervalIn": MessageLookupByLibrary.simpleMessage("الفاصل الزمني"),
    "intervalInHours": MessageLookupByLibrary.simpleMessage(
      "الفاصل بين الجرعات (بالساعات):",
    ),
    "itsTime": m5,
    "language": MessageLookupByLibrary.simpleMessage("اللغة"),
    "lastName": MessageLookupByLibrary.simpleMessage("الاسم الأخير"),
    "light": MessageLookupByLibrary.simpleMessage("نهاري"),
    "loading": MessageLookupByLibrary.simpleMessage("جارٍ التحميل . . . "),
    "loginAs": m6,
    "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "male": MessageLookupByLibrary.simpleMessage("ذكر"),
    "medicalExamination": MessageLookupByLibrary.simpleMessage("الفحص الطبي"),
    "medicalRecord": MessageLookupByLibrary.simpleMessage("السجل الطبي"),
    "medical_record": MessageLookupByLibrary.simpleMessage("السجلات الطبية"),
    "medicine": MessageLookupByLibrary.simpleMessage("دواء"),
    "middleName": MessageLookupByLibrary.simpleMessage("اسم الأب"),
    "minutes": MessageLookupByLibrary.simpleMessage("دقائق"),
    "mothersName": MessageLookupByLibrary.simpleMessage("اسم الأم"),
    "nationalNumber": MessageLookupByLibrary.simpleMessage("رقم الهوية"),
    "noAppointments": MessageLookupByLibrary.simpleMessage(
      "لا يوجد مواعيد قادمة.",
    ),
    "noAvailableDays": MessageLookupByLibrary.simpleMessage(
      "لا يوجد أيام متاحة للحجز حالياً.",
    ),
    "noBiography": MessageLookupByLibrary.simpleMessage(
      "لا توجد سيرة ذاتية متاحة",
    ),
    "noDisease": MessageLookupByLibrary.simpleMessage(
      "لم يتم علاج أي مرض سابقاً.",
    ),
    "noMedications": MessageLookupByLibrary.simpleMessage(
      "لا يوجد أدوية لأخذها.",
    ),
    "noPreviousMedicalRecord": MessageLookupByLibrary.simpleMessage(
      "لا يوجد سجلات طبية سابقة.",
    ),
    "nonTemporary": MessageLookupByLibrary.simpleMessage("غير مؤقت"),
    "notCompleted": MessageLookupByLibrary.simpleMessage("غير مكتمل"),
    "now": MessageLookupByLibrary.simpleMessage("الآن"),
    "numberOfDoses": MessageLookupByLibrary.simpleMessage("عدد الجرعات:"),
    "ok": MessageLookupByLibrary.simpleMessage("حسنا"),
    "or": MessageLookupByLibrary.simpleMessage("أو"),
    "otpEmpty": MessageLookupByLibrary.simpleMessage("الرجاء إدخال رمز التحقق"),
    "otpIncomplete": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال جميع الأرقام الأربعة لرمز التحقق",
    ),
    "outOf": MessageLookupByLibrary.simpleMessage("من أصل"),
    "paid": MessageLookupByLibrary.simpleMessage("مدفوع"),
    "patient": MessageLookupByLibrary.simpleMessage("مريض"),
    "payAtExamination": MessageLookupByLibrary.simpleMessage(
      "ادفع عند المعاينة",
    ),
    "payNow": MessageLookupByLibrary.simpleMessage("ادفع الآن"),
    "paymentFailed": MessageLookupByLibrary.simpleMessage("فشل في عملية الدفع"),
    "paymentSuccess": MessageLookupByLibrary.simpleMessage("تم الدفع بنجاح"),
    "personalInfo": MessageLookupByLibrary.simpleMessage("المعلومات الشخصية"),
    "phoneEmpty": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال رقم الهاتف",
    ),
    "phoneInvalid": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون رقم الهاتف 10 أرقام ويبدأ بـ 09",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
    "pleaseConfirm": MessageLookupByLibrary.simpleMessage("يرجى التأكيد"),
    "prescription": MessageLookupByLibrary.simpleMessage("الوصفة الطبية"),
    "prescriptionSentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم إرسال الوصفة بنجاح",
    ),
    "previous": MessageLookupByLibrary.simpleMessage("السابق"),
    "processingPayment": MessageLookupByLibrary.simpleMessage(
      "جارٍ معالجة الدفع...",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("الحساب"),
    "progressWillBeSaved": MessageLookupByLibrary.simpleMessage(
      "سوف يتم حفظ تقدمك من اجل زياراتك المستقبلية",
    ),
    "readLess": MessageLookupByLibrary.simpleMessage("اقرأ أقل"),
    "readMore": MessageLookupByLibrary.simpleMessage("اقرأ المزيد"),
    "recipeDetails": MessageLookupByLibrary.simpleMessage("تفاصيل الوصفة"),
    "remaining": MessageLookupByLibrary.simpleMessage("متبقي"),
    "requiredField": MessageLookupByLibrary.simpleMessage("مطلوب"),
    "retry": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
    "scanQrCode": MessageLookupByLibrary.simpleMessage("مسح رمز QR"),
    "search": MessageLookupByLibrary.simpleMessage("ابحث هنا..."),
    "selectBirthdate": MessageLookupByLibrary.simpleMessage("حدد تاريخ ميلادك"),
    "selectDiagnosisType": MessageLookupByLibrary.simpleMessage(
      "اختر نوع التشخيص",
    ),
    "sendCode": MessageLookupByLibrary.simpleMessage("إرسال الرمز"),
    "sessionCost": MessageLookupByLibrary.simpleMessage("كلفة الجلسة"),
    "skipped": MessageLookupByLibrary.simpleMessage("فائت"),
    "specialities": MessageLookupByLibrary.simpleMessage("الاختصاصات"),
    "specialization": MessageLookupByLibrary.simpleMessage("التخصص"),
    "submitButton": MessageLookupByLibrary.simpleMessage("إرسال"),
    "suggestionsLoadingError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ أثناء تحميل الاقتراحات 😢",
    ),
    "takeTheMedicine": MessageLookupByLibrary.simpleMessage("خذ الدواء "),
    "tapToScan": MessageLookupByLibrary.simpleMessage("اضغط لمسح QR المريض"),
    "temporary": MessageLookupByLibrary.simpleMessage("مؤقت"),
    "theme": MessageLookupByLibrary.simpleMessage("النمط"),
    "time": MessageLookupByLibrary.simpleMessage("الوقت"),
    "todaySessions": MessageLookupByLibrary.simpleMessage("جلسات اليوم"),
    "unauthorizedRole": MessageLookupByLibrary.simpleMessage(
      "عذراً، ليس لديك الصلاحية للوصول بهذا الدور",
    ),
    "unpaid": MessageLookupByLibrary.simpleMessage("غير مدفوع"),
    "upcoming": MessageLookupByLibrary.simpleMessage("القادم"),
    "uploadAnalysisImage": MessageLookupByLibrary.simpleMessage(
      "ارفع صورة التحليل",
    ),
    "uploadImage": MessageLookupByLibrary.simpleMessage("رفع صورة"),
    "useItHere": MessageLookupByLibrary.simpleMessage("استخدمه هنا."),
    "user_scan": MessageLookupByLibrary.simpleMessage(" رمز QR"),
    "verificationCodeSent": MessageLookupByLibrary.simpleMessage(
      "تم إرسال رمز التحقق إليك بنجاح.",
    ),
    "verificationSuccess": MessageLookupByLibrary.simpleMessage(
      "تم التحقق بنجاح",
    ),
    "waiting": MessageLookupByLibrary.simpleMessage("قيد الانتظار"),
    "wasTaken": MessageLookupByLibrary.simpleMessage("تم تناولها"),
    "youWantToLogOut": MessageLookupByLibrary.simpleMessage(
      "هل انت متاكد من أنك تود القيام بتسجيل الخروج",
    ),
    "yourLanguage": MessageLookupByLibrary.simpleMessage("اختر اللغة:"),
    "yourTheme": MessageLookupByLibrary.simpleMessage("نمطك:"),
  };
}
