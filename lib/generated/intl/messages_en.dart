// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(medicineName) =>
      "Are you sure you took the medication ${medicineName} ?";

  static String m1(value) => "Add \"${value}\"";

  static String m2(doctor, date, time) =>
      "Your appointment with Dr. ${doctor} is confirmed for ${date} at ${time}.";

  static String m3(doctor, date, startTime, endTime, sessionCost) =>
      "Your appointment with Dr. ${doctor} is confirmed for ${date} from ${startTime} to ${endTime} At a cost of ${sessionCost}\$.";

  static String m4(value) => "Hello ${value}!";

  static String m5(medicineName) => "It\'s time to take ${medicineName} ";

  static String m6(role) =>
      "Enter your phone number to complete your login as a ${role}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "AreYouSure": m0,
    "Confirmation": MessageLookupByLibrary.simpleMessage(
      "Confirmation of taking the medication!",
    ),
    "aboutUs": MessageLookupByLibrary.simpleMessage("About Us"),
    "addNewMedicine": MessageLookupByLibrary.simpleMessage("Add new medicine"),
    "addValue": m1,
    "aiVoiceChat": MessageLookupByLibrary.simpleMessage("AI Voice chat"),
    "analysis": MessageLookupByLibrary.simpleMessage("Analysis"),
    "analysisDescription": MessageLookupByLibrary.simpleMessage(
      "Analysis description",
    ),
    "appBarTitle": MessageLookupByLibrary.simpleMessage(
      "We Need Some Info About You!",
    ),
    "appointmentConfirmed": m2,
    "appointmentConfirmedRange": m3,
    "arabic": MessageLookupByLibrary.simpleMessage("Arabic"),
    "archive": MessageLookupByLibrary.simpleMessage("Archive"),
    "askPatientToOpenQr": MessageLookupByLibrary.simpleMessage(
      "Ask the patient to open their profile\'s QR code.",
    ),
    "availableBalance": MessageLookupByLibrary.simpleMessage(
      "Available balance",
    ),
    "balance": MessageLookupByLibrary.simpleMessage("Balance"),
    "biography": MessageLookupByLibrary.simpleMessage("Biography"),
    "birthdate": MessageLookupByLibrary.simpleMessage("Birthdate"),
    "book": MessageLookupByLibrary.simpleMessage("Book"),
    "booking_success": MessageLookupByLibrary.simpleMessage(
      "Booking successful",
    ),
    "calendar": MessageLookupByLibrary.simpleMessage("Calendar"),
    "callUs": MessageLookupByLibrary.simpleMessage("Call us plz."),
    "cancelAppointmentConfirmation": MessageLookupByLibrary.simpleMessage(
      "Do you want to cancel your appointment?",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("Categories"),
    "changeImage": MessageLookupByLibrary.simpleMessage("Change Image"),
    "checkCode": MessageLookupByLibrary.simpleMessage("Check the code"),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "complete": MessageLookupByLibrary.simpleMessage("Complete"),
    "completeProfile": MessageLookupByLibrary.simpleMessage(
      "Please complete your profile",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Completed"),
    "confirmed": MessageLookupByLibrary.simpleMessage(
      "This medication has been confirmed to be taken.",
    ),
    "congratulations": MessageLookupByLibrary.simpleMessage("Congratulations!"),
    "consultationDuration": MessageLookupByLibrary.simpleMessage(
      "Consultation Duration",
    ),
    "dailyReminders": MessageLookupByLibrary.simpleMessage("Daily Reminders"),
    "dark": MessageLookupByLibrary.simpleMessage("Dark"),
    "diagnosis": MessageLookupByLibrary.simpleMessage("Diagnosis"),
    "doctor": MessageLookupByLibrary.simpleMessage("Doctor"),
    "doctorDetail": MessageLookupByLibrary.simpleMessage("Doctor Detail"),
    "done": MessageLookupByLibrary.simpleMessage("Done"),
    "dose": MessageLookupByLibrary.simpleMessage("dose"),
    "drug": MessageLookupByLibrary.simpleMessage("Drug"),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "enterAnalysisDescription": MessageLookupByLibrary.simpleMessage(
      "Enter analysis description",
    ),
    "enterAnalysisName": MessageLookupByLibrary.simpleMessage(
      "Enter analysis name",
    ),
    "enterCode": MessageLookupByLibrary.simpleMessage(
      "Enter verification code",
    ),
    "enterDiagnosisDescription": MessageLookupByLibrary.simpleMessage(
      "Enter diagnosis description",
    ),
    "enterDiagnosisName": MessageLookupByLibrary.simpleMessage(
      "Enter diagnosis name",
    ),
    "enterDiagnosisType": MessageLookupByLibrary.simpleMessage(
      "Enter diagnosis type",
    ),
    "enterFirstName": MessageLookupByLibrary.simpleMessage("Enter first name"),
    "enterLastName": MessageLookupByLibrary.simpleMessage("Enter last name"),
    "enterMedicineDescription": MessageLookupByLibrary.simpleMessage(
      "Enter medicine description",
    ),
    "enterMedicineName": MessageLookupByLibrary.simpleMessage(
      "Enter medicine name",
    ),
    "enterMiddleName": MessageLookupByLibrary.simpleMessage(
      "Enter middle name",
    ),
    "enterMothersName": MessageLookupByLibrary.simpleMessage(
      "Enter mother\'s name",
    ),
    "enterNationalNumber": MessageLookupByLibrary.simpleMessage(
      "Enter national number",
    ),
    "escapeCounter": MessageLookupByLibrary.simpleMessage("Escape Counter"),
    "female": MessageLookupByLibrary.simpleMessage("Female"),
    "findTopDoctor": MessageLookupByLibrary.simpleMessage(
      "Let\'s find\nyour top doctor!",
    ),
    "firstName": MessageLookupByLibrary.simpleMessage("First Name"),
    "gender": MessageLookupByLibrary.simpleMessage("Gender"),
    "hello": m4,
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "hours": MessageLookupByLibrary.simpleMessage("hours"),
    "howCanIHelpYou": MessageLookupByLibrary.simpleMessage(
      "How can i help you",
    ),
    "imageUploadFailed": MessageLookupByLibrary.simpleMessage(
      "Failed to upload image",
    ),
    "imageUploaded": MessageLookupByLibrary.simpleMessage(
      "Image uploaded successfully",
    ),
    "intervalIn": MessageLookupByLibrary.simpleMessage("Interval in"),
    "intervalInHours": MessageLookupByLibrary.simpleMessage(
      "Interval in hours:",
    ),
    "itsTime": m5,
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "lastName": MessageLookupByLibrary.simpleMessage("Last Name"),
    "light": MessageLookupByLibrary.simpleMessage("Light"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading . . . "),
    "loginAs": m6,
    "logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "male": MessageLookupByLibrary.simpleMessage("Male"),
    "medicalExamination": MessageLookupByLibrary.simpleMessage(
      "Medical Examination",
    ),
    "medicalRecord": MessageLookupByLibrary.simpleMessage("Medical Record"),
    "medical_record": MessageLookupByLibrary.simpleMessage("Medical Record"),
    "medicine": MessageLookupByLibrary.simpleMessage("Medicine"),
    "middleName": MessageLookupByLibrary.simpleMessage("Middle Name"),
    "minutes": MessageLookupByLibrary.simpleMessage("minutes"),
    "mothersName": MessageLookupByLibrary.simpleMessage("Mother\'s Name"),
    "nationalNumber": MessageLookupByLibrary.simpleMessage("National Number"),
    "noAppointments": MessageLookupByLibrary.simpleMessage(
      "There are no upcoming appointments.",
    ),
    "noAvailableDays": MessageLookupByLibrary.simpleMessage(
      "There are no available days for booking.",
    ),
    "noBiography": MessageLookupByLibrary.simpleMessage(
      "No biography available",
    ),
    "noDisease": MessageLookupByLibrary.simpleMessage(
      "No disease has been treated previously.",
    ),
    "noMedications": MessageLookupByLibrary.simpleMessage(
      "There are no medications to take.",
    ),
    "noPreviousMedicalRecord": MessageLookupByLibrary.simpleMessage(
      "There is no previous medical record.",
    ),
    "nonTemporary": MessageLookupByLibrary.simpleMessage("Non-Temporary"),
    "notCompleted": MessageLookupByLibrary.simpleMessage("Not Completed"),
    "now": MessageLookupByLibrary.simpleMessage("Now"),
    "numberOfDoses": MessageLookupByLibrary.simpleMessage("Number of doses:"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "or": MessageLookupByLibrary.simpleMessage("or"),
    "otpEmpty": MessageLookupByLibrary.simpleMessage(
      "Please enter the verification code",
    ),
    "otpIncomplete": MessageLookupByLibrary.simpleMessage(
      "Please enter all 4 digits of the verification code",
    ),
    "outOf": MessageLookupByLibrary.simpleMessage("out of"),
    "paid": MessageLookupByLibrary.simpleMessage("Paid"),
    "patient": MessageLookupByLibrary.simpleMessage("Patient"),
    "payAtExamination": MessageLookupByLibrary.simpleMessage(
      "Pay at Examination",
    ),
    "payNow": MessageLookupByLibrary.simpleMessage("Pay Now"),
    "paymentFailed": MessageLookupByLibrary.simpleMessage("Payment failed"),
    "paymentSuccess": MessageLookupByLibrary.simpleMessage(
      "Payment successful",
    ),
    "personalInfo": MessageLookupByLibrary.simpleMessage(
      "Personal Information",
    ),
    "phoneEmpty": MessageLookupByLibrary.simpleMessage(
      "Please enter your phone number",
    ),
    "phoneInvalid": MessageLookupByLibrary.simpleMessage(
      "Phone number must be 10 digits and start with 09",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "pleaseConfirm": MessageLookupByLibrary.simpleMessage("Please confirm"),
    "prescription": MessageLookupByLibrary.simpleMessage("Prescription"),
    "prescriptionSentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Prescription sent successfully",
    ),
    "previous": MessageLookupByLibrary.simpleMessage("Previous"),
    "processingPayment": MessageLookupByLibrary.simpleMessage(
      "Processing payment...",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "progressWillBeSaved": MessageLookupByLibrary.simpleMessage(
      "Your progress will be saved for future visits.",
    ),
    "readLess": MessageLookupByLibrary.simpleMessage("Read less"),
    "readMore": MessageLookupByLibrary.simpleMessage("Read more"),
    "recipeDetails": MessageLookupByLibrary.simpleMessage("Recipe Details"),
    "remaining": MessageLookupByLibrary.simpleMessage("Remaining"),
    "requiredField": MessageLookupByLibrary.simpleMessage("Required"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "scanQrCode": MessageLookupByLibrary.simpleMessage("Scan QR Code"),
    "search": MessageLookupByLibrary.simpleMessage("Search here..."),
    "selectBirthdate": MessageLookupByLibrary.simpleMessage(
      "Select your birthdate",
    ),
    "selectDiagnosisType": MessageLookupByLibrary.simpleMessage(
      "Select diagnosis type",
    ),
    "sendCode": MessageLookupByLibrary.simpleMessage("Send code"),
    "sessionCost": MessageLookupByLibrary.simpleMessage("session cost"),
    "skipped": MessageLookupByLibrary.simpleMessage("Skipped"),
    "specialities": MessageLookupByLibrary.simpleMessage("Specialities"),
    "specialization": MessageLookupByLibrary.simpleMessage("Specialization"),
    "submitButton": MessageLookupByLibrary.simpleMessage("Submit"),
    "suggestionsLoadingError": MessageLookupByLibrary.simpleMessage(
      "An error occurred while loading suggestions 😢",
    ),
    "takeTheMedicine": MessageLookupByLibrary.simpleMessage(
      "Take The Medicine",
    ),
    "tapToScan": MessageLookupByLibrary.simpleMessage(
      "Tap to scan patient\'s QR code",
    ),
    "temporary": MessageLookupByLibrary.simpleMessage("Temporary"),
    "theme": MessageLookupByLibrary.simpleMessage("Theme"),
    "time": MessageLookupByLibrary.simpleMessage("Time"),
    "todaySessions": MessageLookupByLibrary.simpleMessage("Today\'s Sessions"),
    "unauthorizedRole": MessageLookupByLibrary.simpleMessage(
      "Sorry, you don\'t have permission to access with this role",
    ),
    "unpaid": MessageLookupByLibrary.simpleMessage("Unpaid"),
    "upcoming": MessageLookupByLibrary.simpleMessage("Upcoming"),
    "uploadAnalysisImage": MessageLookupByLibrary.simpleMessage(
      "Upload analysis image",
    ),
    "uploadImage": MessageLookupByLibrary.simpleMessage("Upload Image"),
    "useItHere": MessageLookupByLibrary.simpleMessage("Use it here."),
    "user_scan": MessageLookupByLibrary.simpleMessage("QR Code"),
    "verificationCodeSent": MessageLookupByLibrary.simpleMessage(
      "A verification code has been sent to you successfully.",
    ),
    "verificationSuccess": MessageLookupByLibrary.simpleMessage(
      "Verification successful",
    ),
    "waiting": MessageLookupByLibrary.simpleMessage("Waiting"),
    "wasTaken": MessageLookupByLibrary.simpleMessage("was taken"),
    "youWantToLogOut": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to log out? ",
    ),
    "yourLanguage": MessageLookupByLibrary.simpleMessage("Your Language :"),
    "yourTheme": MessageLookupByLibrary.simpleMessage("Your Theme :"),
  };
}
