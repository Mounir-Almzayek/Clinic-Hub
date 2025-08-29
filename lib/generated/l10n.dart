// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `We Need Some Info About You!`
  String get appBarTitle {
    return Intl.message(
      'We Need Some Info About You!',
      name: 'appBarTitle',
      desc: '',
      args: [],
    );
  }

  /// `First Name`
  String get firstName {
    return Intl.message('First Name', name: 'firstName', desc: '', args: []);
  }

  /// `Middle Name`
  String get middleName {
    return Intl.message('Middle Name', name: 'middleName', desc: '', args: []);
  }

  /// `Last Name`
  String get lastName {
    return Intl.message('Last Name', name: 'lastName', desc: '', args: []);
  }

  /// `Mother's Name`
  String get mothersName {
    return Intl.message(
      'Mother\'s Name',
      name: 'mothersName',
      desc: '',
      args: [],
    );
  }

  /// `Birthdate`
  String get birthdate {
    return Intl.message('Birthdate', name: 'birthdate', desc: '', args: []);
  }

  /// `National Number`
  String get nationalNumber {
    return Intl.message(
      'National Number',
      name: 'nationalNumber',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get gender {
    return Intl.message('Gender', name: 'gender', desc: '', args: []);
  }

  /// `Submit`
  String get submitButton {
    return Intl.message('Submit', name: 'submitButton', desc: '', args: []);
  }

  /// `Enter first name`
  String get enterFirstName {
    return Intl.message(
      'Enter first name',
      name: 'enterFirstName',
      desc: '',
      args: [],
    );
  }

  /// `Enter middle name`
  String get enterMiddleName {
    return Intl.message(
      'Enter middle name',
      name: 'enterMiddleName',
      desc: '',
      args: [],
    );
  }

  /// `Enter last name`
  String get enterLastName {
    return Intl.message(
      'Enter last name',
      name: 'enterLastName',
      desc: '',
      args: [],
    );
  }

  /// `Enter mother's name`
  String get enterMothersName {
    return Intl.message(
      'Enter mother\'s name',
      name: 'enterMothersName',
      desc: '',
      args: [],
    );
  }

  /// `Select your birthdate`
  String get selectBirthdate {
    return Intl.message(
      'Select your birthdate',
      name: 'selectBirthdate',
      desc: '',
      args: [],
    );
  }

  /// `Enter national number`
  String get enterNationalNumber {
    return Intl.message(
      'Enter national number',
      name: 'enterNationalNumber',
      desc: '',
      args: [],
    );
  }

  /// `Required`
  String get requiredField {
    return Intl.message('Required', name: 'requiredField', desc: '', args: []);
  }

  /// `Male`
  String get male {
    return Intl.message('Male', name: 'male', desc: '', args: []);
  }

  /// `Female`
  String get female {
    return Intl.message('Female', name: 'female', desc: '', args: []);
  }

  /// `Hello {value}!`
  String hello(Object value) {
    return Intl.message(
      'Hello $value!',
      name: 'hello',
      desc: '',
      args: [value],
    );
  }

  /// `Completed`
  String get completed {
    return Intl.message('Completed', name: 'completed', desc: '', args: []);
  }

  /// `Not Completed`
  String get notCompleted {
    return Intl.message(
      'Not Completed',
      name: 'notCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Daily Reminders`
  String get dailyReminders {
    return Intl.message(
      'Daily Reminders',
      name: 'dailyReminders',
      desc: '',
      args: [],
    );
  }

  /// `There are no medications to take.`
  String get noMedications {
    return Intl.message(
      'There are no medications to take.',
      name: 'noMedications',
      desc: '',
      args: [],
    );
  }

  /// `There is no previous medical record.`
  String get noPreviousMedicalRecord {
    return Intl.message(
      'There is no previous medical record.',
      name: 'noPreviousMedicalRecord',
      desc: '',
      args: [],
    );
  }

  /// `There are no upcoming appointments.`
  String get noAppointments {
    return Intl.message(
      'There are no upcoming appointments.',
      name: 'noAppointments',
      desc: '',
      args: [],
    );
  }

  /// `Call us plz.`
  String get callUs {
    return Intl.message('Call us plz.', name: 'callUs', desc: '', args: []);
  }

  /// `No disease has been treated previously.`
  String get noDisease {
    return Intl.message(
      'No disease has been treated previously.',
      name: 'noDisease',
      desc: '',
      args: [],
    );
  }

  /// `Search here...`
  String get search {
    return Intl.message('Search here...', name: 'search', desc: '', args: []);
  }

  /// `Let's find\nyour top doctor!`
  String get findTopDoctor {
    return Intl.message(
      'Let\'s find\nyour top doctor!',
      name: 'findTopDoctor',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Biography`
  String get biography {
    return Intl.message('Biography', name: 'biography', desc: '', args: []);
  }

  /// `Read more`
  String get readMore {
    return Intl.message('Read more', name: 'readMore', desc: '', args: []);
  }

  /// `Read less`
  String get readLess {
    return Intl.message('Read less', name: 'readLess', desc: '', args: []);
  }

  /// `No biography available`
  String get noBiography {
    return Intl.message(
      'No biography available',
      name: 'noBiography',
      desc: '',
      args: [],
    );
  }

  /// `Specialities`
  String get specialities {
    return Intl.message(
      'Specialities',
      name: 'specialities',
      desc: '',
      args: [],
    );
  }

  /// `Calendar`
  String get calendar {
    return Intl.message('Calendar', name: 'calendar', desc: '', args: []);
  }

  /// `Time`
  String get time {
    return Intl.message('Time', name: 'time', desc: '', args: []);
  }

  /// `Book`
  String get book {
    return Intl.message('Book', name: 'book', desc: '', args: []);
  }

  /// `Booking successful`
  String get booking_success {
    return Intl.message(
      'Booking successful',
      name: 'booking_success',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while loading suggestions 😢`
  String get suggestionsLoadingError {
    return Intl.message(
      'An error occurred while loading suggestions 😢',
      name: 'suggestionsLoadingError',
      desc: '',
      args: [],
    );
  }

  /// `Add "{value}"`
  String addValue(Object value) {
    return Intl.message(
      'Add "$value"',
      name: 'addValue',
      desc: '',
      args: [value],
    );
  }

  /// `QR Code`
  String get user_scan {
    return Intl.message('QR Code', name: 'user_scan', desc: '', args: []);
  }

  /// `Medical Record`
  String get medical_record {
    return Intl.message(
      'Medical Record',
      name: 'medical_record',
      desc: '',
      args: [],
    );
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `About Us`
  String get aboutUs {
    return Intl.message('About Us', name: 'aboutUs', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Diagnosis`
  String get diagnosis {
    return Intl.message('Diagnosis', name: 'diagnosis', desc: '', args: []);
  }

  /// `Your Language :`
  String get yourLanguage {
    return Intl.message(
      'Your Language :',
      name: 'yourLanguage',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Arabic`
  String get arabic {
    return Intl.message('Arabic', name: 'arabic', desc: '', args: []);
  }

  /// `Your Theme :`
  String get yourTheme {
    return Intl.message('Your Theme :', name: 'yourTheme', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `Are you sure you want to log out? `
  String get youWantToLogOut {
    return Intl.message(
      'Are you sure you want to log out? ',
      name: 'youWantToLogOut',
      desc: '',
      args: [],
    );
  }

  /// `Your progress will be saved for future visits.`
  String get progressWillBeSaved {
    return Intl.message(
      'Your progress will be saved for future visits.',
      name: 'progressWillBeSaved',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Archive`
  String get archive {
    return Intl.message('Archive', name: 'archive', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Enter your phone number to complete your login as a {role}`
  String loginAs(Object role) {
    return Intl.message(
      'Enter your phone number to complete your login as a $role',
      name: 'loginAs',
      desc: '',
      args: [role],
    );
  }

  /// `Doctor`
  String get doctor {
    return Intl.message('Doctor', name: 'doctor', desc: '', args: []);
  }

  /// `Patient`
  String get patient {
    return Intl.message('Patient', name: 'patient', desc: '', args: []);
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Send code`
  String get sendCode {
    return Intl.message('Send code', name: 'sendCode', desc: '', args: []);
  }

  /// `Please enter your phone number`
  String get phoneEmpty {
    return Intl.message(
      'Please enter your phone number',
      name: 'phoneEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Phone number must be 10 digits and start with 09`
  String get phoneInvalid {
    return Intl.message(
      'Phone number must be 10 digits and start with 09',
      name: 'phoneInvalid',
      desc: '',
      args: [],
    );
  }

  /// `A verification code has been sent to you successfully.`
  String get verificationCodeSent {
    return Intl.message(
      'A verification code has been sent to you successfully.',
      name: 'verificationCodeSent',
      desc: '',
      args: [],
    );
  }

  /// `Use it here.`
  String get useItHere {
    return Intl.message('Use it here.', name: 'useItHere', desc: '', args: []);
  }

  /// `Check the code`
  String get checkCode {
    return Intl.message(
      'Check the code',
      name: 'checkCode',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the verification code`
  String get otpEmpty {
    return Intl.message(
      'Please enter the verification code',
      name: 'otpEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Please enter all 4 digits of the verification code`
  String get otpIncomplete {
    return Intl.message(
      'Please enter all 4 digits of the verification code',
      name: 'otpIncomplete',
      desc: '',
      args: [],
    );
  }

  /// `Verification successful`
  String get verificationSuccess {
    return Intl.message(
      'Verification successful',
      name: 'verificationSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Please complete your profile`
  String get completeProfile {
    return Intl.message(
      'Please complete your profile',
      name: 'completeProfile',
      desc: '',
      args: [],
    );
  }

  /// `Enter verification code`
  String get enterCode {
    return Intl.message(
      'Enter verification code',
      name: 'enterCode',
      desc: 'Text shown in the OTP input field',
      args: [],
    );
  }

  /// `Doctor Detail`
  String get doctorDetail {
    return Intl.message(
      'Doctor Detail',
      name: 'doctorDetail',
      desc: '',
      args: [],
    );
  }

  /// `How can i help you`
  String get howCanIHelpYou {
    return Intl.message(
      'How can i help you',
      name: 'howCanIHelpYou',
      desc: '',
      args: [],
    );
  }

  /// `Scan QR Code`
  String get scanQrCode {
    return Intl.message('Scan QR Code', name: 'scanQrCode', desc: '', args: []);
  }

  /// `Ask the patient to open their profile's QR code.`
  String get askPatientToOpenQr {
    return Intl.message(
      'Ask the patient to open their profile\'s QR code.',
      name: 'askPatientToOpenQr',
      desc: '',
      args: [],
    );
  }

  /// `Today's Sessions`
  String get todaySessions {
    return Intl.message(
      'Today\'s Sessions',
      name: 'todaySessions',
      desc: '',
      args: [],
    );
  }

  /// `Remaining`
  String get remaining {
    return Intl.message('Remaining', name: 'remaining', desc: '', args: []);
  }

  /// `Tap to scan patient's QR code`
  String get tapToScan {
    return Intl.message(
      'Tap to scan patient\'s QR code',
      name: 'tapToScan',
      desc: '',
      args: [],
    );
  }

  /// `Previous`
  String get previous {
    return Intl.message('Previous', name: 'previous', desc: '', args: []);
  }

  /// `Complete`
  String get complete {
    return Intl.message('Complete', name: 'complete', desc: '', args: []);
  }

  /// `Upcoming`
  String get upcoming {
    return Intl.message('Upcoming', name: 'upcoming', desc: '', args: []);
  }

  /// `Please confirm`
  String get pleaseConfirm {
    return Intl.message(
      'Please confirm',
      name: 'pleaseConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to cancel your appointment?`
  String get cancelAppointmentConfirmation {
    return Intl.message(
      'Do you want to cancel your appointment?',
      name: 'cancelAppointmentConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message('Done', name: 'done', desc: '', args: []);
  }

  /// `Recipe Details`
  String get recipeDetails {
    return Intl.message(
      'Recipe Details',
      name: 'recipeDetails',
      desc: '',
      args: [],
    );
  }

  /// `Analysis`
  String get analysis {
    return Intl.message('Analysis', name: 'analysis', desc: '', args: []);
  }

  /// `Medical Record`
  String get medicalRecord {
    return Intl.message(
      'Medical Record',
      name: 'medicalRecord',
      desc: '',
      args: [],
    );
  }

  /// `Prescription`
  String get prescription {
    return Intl.message(
      'Prescription',
      name: 'prescription',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get or {
    return Intl.message('or', name: 'or', desc: '', args: []);
  }

  /// `Sorry, you don't have permission to access with this role`
  String get unauthorizedRole {
    return Intl.message(
      'Sorry, you don\'t have permission to access with this role',
      name: 'unauthorizedRole',
      desc: '',
      args: [],
    );
  }

  /// `AI Voice chat`
  String get aiVoiceChat {
    return Intl.message(
      'AI Voice chat',
      name: 'aiVoiceChat',
      desc: '',
      args: [],
    );
  }

  /// `Congratulations!`
  String get congratulations {
    return Intl.message(
      'Congratulations!',
      name: 'congratulations',
      desc: '',
      args: [],
    );
  }

  /// `Paid`
  String get paid {
    return Intl.message('Paid', name: 'paid', desc: '', args: []);
  }

  /// `Unpaid`
  String get unpaid {
    return Intl.message('Unpaid', name: 'unpaid', desc: '', args: []);
  }

  /// `Pay Now`
  String get payNow {
    return Intl.message('Pay Now', name: 'payNow', desc: '', args: []);
  }

  /// `Temporary`
  String get temporary {
    return Intl.message('Temporary', name: 'temporary', desc: '', args: []);
  }

  /// `Non-Temporary`
  String get nonTemporary {
    return Intl.message(
      'Non-Temporary',
      name: 'nonTemporary',
      desc: '',
      args: [],
    );
  }

  /// `Select diagnosis type`
  String get selectDiagnosisType {
    return Intl.message(
      'Select diagnosis type',
      name: 'selectDiagnosisType',
      desc: '',
      args: [],
    );
  }

  /// `Pay at Examination`
  String get payAtExamination {
    return Intl.message(
      'Pay at Examination',
      name: 'payAtExamination',
      desc: '',
      args: [],
    );
  }

  /// `Payment successful`
  String get paymentSuccess {
    return Intl.message(
      'Payment successful',
      name: 'paymentSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Payment failed`
  String get paymentFailed {
    return Intl.message(
      'Payment failed',
      name: 'paymentFailed',
      desc: '',
      args: [],
    );
  }

  /// `Processing payment...`
  String get processingPayment {
    return Intl.message(
      'Processing payment...',
      name: 'processingPayment',
      desc: '',
      args: [],
    );
  }

  /// `Your appointment with Dr. {doctor} is confirmed for {date} at {time}.`
  String appointmentConfirmed(Object doctor, Object date, Object time) {
    return Intl.message(
      'Your appointment with Dr. $doctor is confirmed for $date at $time.',
      name: 'appointmentConfirmed',
      desc: '',
      args: [doctor, date, time],
    );
  }

  /// `Your appointment with Dr. {doctor} is confirmed for {date} from {startTime} to {endTime} At a cost of {sessionCost}$.`
  String appointmentConfirmedRange(
    Object doctor,
    Object date,
    Object startTime,
    Object endTime,
    Object sessionCost,
  ) {
    return Intl.message(
      'Your appointment with Dr. $doctor is confirmed for $date from $startTime to $endTime At a cost of $sessionCost\$.',
      name: 'appointmentConfirmedRange',
      desc: '',
      args: [doctor, date, startTime, endTime, sessionCost],
    );
  }

  /// `There are no available days for booking.`
  String get noAvailableDays {
    return Intl.message(
      'There are no available days for booking.',
      name: 'noAvailableDays',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Medicine`
  String get medicine {
    return Intl.message('Medicine', name: 'medicine', desc: '', args: []);
  }

  /// `Enter diagnosis name`
  String get enterDiagnosisName {
    return Intl.message(
      'Enter diagnosis name',
      name: 'enterDiagnosisName',
      desc: '',
      args: [],
    );
  }

  /// `Enter diagnosis type`
  String get enterDiagnosisType {
    return Intl.message(
      'Enter diagnosis type',
      name: 'enterDiagnosisType',
      desc: '',
      args: [],
    );
  }

  /// `Enter analysis name`
  String get enterAnalysisName {
    return Intl.message(
      'Enter analysis name',
      name: 'enterAnalysisName',
      desc: '',
      args: [],
    );
  }

  /// `Enter medicine name`
  String get enterMedicineName {
    return Intl.message(
      'Enter medicine name',
      name: 'enterMedicineName',
      desc: '',
      args: [],
    );
  }

  /// `Number of doses:`
  String get numberOfDoses {
    return Intl.message(
      'Number of doses:',
      name: 'numberOfDoses',
      desc: '',
      args: [],
    );
  }

  /// `dose`
  String get dose {
    return Intl.message('dose', name: 'dose', desc: '', args: []);
  }

  /// `out of`
  String get outOf {
    return Intl.message('out of', name: 'outOf', desc: '', args: []);
  }

  /// `was taken`
  String get wasTaken {
    return Intl.message('was taken', name: 'wasTaken', desc: '', args: []);
  }

  /// `Interval in`
  String get intervalIn {
    return Intl.message('Interval in', name: 'intervalIn', desc: '', args: []);
  }

  /// `hours`
  String get hours {
    return Intl.message('hours', name: 'hours', desc: '', args: []);
  }

  /// `Interval in hours:`
  String get intervalInHours {
    return Intl.message(
      'Interval in hours:',
      name: 'intervalInHours',
      desc: '',
      args: [],
    );
  }

  /// `Add new medicine`
  String get addNewMedicine {
    return Intl.message(
      'Add new medicine',
      name: 'addNewMedicine',
      desc: '',
      args: [],
    );
  }

  /// `Upload analysis image`
  String get uploadAnalysisImage {
    return Intl.message(
      'Upload analysis image',
      name: 'uploadAnalysisImage',
      desc: '',
      args: [],
    );
  }

  /// `Loading . . . `
  String get loading {
    return Intl.message('Loading . . . ', name: 'loading', desc: '', args: []);
  }

  /// `Now`
  String get now {
    return Intl.message('Now', name: 'now', desc: '', args: []);
  }

  /// `Skipped`
  String get skipped {
    return Intl.message('Skipped', name: 'skipped', desc: '', args: []);
  }

  /// `Waiting`
  String get waiting {
    return Intl.message('Waiting', name: 'waiting', desc: '', args: []);
  }

  /// `Drug`
  String get drug {
    return Intl.message('Drug', name: 'drug', desc: '', args: []);
  }

  /// `Enter diagnosis description`
  String get enterDiagnosisDescription {
    return Intl.message(
      'Enter diagnosis description',
      name: 'enterDiagnosisDescription',
      desc: '',
      args: [],
    );
  }

  /// `Analysis description`
  String get analysisDescription {
    return Intl.message(
      'Analysis description',
      name: 'analysisDescription',
      desc: '',
      args: [],
    );
  }

  /// `Enter medicine description`
  String get enterMedicineDescription {
    return Intl.message(
      'Enter medicine description',
      name: 'enterMedicineDescription',
      desc: '',
      args: [],
    );
  }

  /// `Enter analysis description`
  String get enterAnalysisDescription {
    return Intl.message(
      'Enter analysis description',
      name: 'enterAnalysisDescription',
      desc: '',
      args: [],
    );
  }

  /// `Medical Examination`
  String get medicalExamination {
    return Intl.message(
      'Medical Examination',
      name: 'medicalExamination',
      desc: '',
      args: [],
    );
  }

  /// `Prescription sent successfully`
  String get prescriptionSentSuccessfully {
    return Intl.message(
      'Prescription sent successfully',
      name: 'prescriptionSentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get balance {
    return Intl.message('Balance', name: 'balance', desc: '', args: []);
  }

  /// `Available balance`
  String get availableBalance {
    return Intl.message(
      'Available balance',
      name: 'availableBalance',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Personal Information`
  String get personalInfo {
    return Intl.message(
      'Personal Information',
      name: 'personalInfo',
      desc: '',
      args: [],
    );
  }

  /// `Upload Image`
  String get uploadImage {
    return Intl.message(
      'Upload Image',
      name: 'uploadImage',
      desc: '',
      args: [],
    );
  }

  /// `Change Image`
  String get changeImage {
    return Intl.message(
      'Change Image',
      name: 'changeImage',
      desc: '',
      args: [],
    );
  }

  /// `Image uploaded successfully`
  String get imageUploaded {
    return Intl.message(
      'Image uploaded successfully',
      name: 'imageUploaded',
      desc: '',
      args: [],
    );
  }

  /// `Failed to upload image`
  String get imageUploadFailed {
    return Intl.message(
      'Failed to upload image',
      name: 'imageUploadFailed',
      desc: '',
      args: [],
    );
  }

  /// `Consultation Duration`
  String get consultationDuration {
    return Intl.message(
      'Consultation Duration',
      name: 'consultationDuration',
      desc: '',
      args: [],
    );
  }

  /// `Specialization`
  String get specialization {
    return Intl.message(
      'Specialization',
      name: 'specialization',
      desc: '',
      args: [],
    );
  }

  /// `Escape Counter`
  String get escapeCounter {
    return Intl.message(
      'Escape Counter',
      name: 'escapeCounter',
      desc: '',
      args: [],
    );
  }

  /// `minutes`
  String get minutes {
    return Intl.message('minutes', name: 'minutes', desc: '', args: []);
  }

  /// `session cost`
  String get sessionCost {
    return Intl.message(
      'session cost',
      name: 'sessionCost',
      desc: '',
      args: [],
    );
  }

  /// `Take The Medicine`
  String get takeTheMedicine {
    return Intl.message(
      'Take The Medicine',
      name: 'takeTheMedicine',
      desc: '',
      args: [],
    );
  }

  /// `It's time to take {medicineName} `
  String itsTime(Object medicineName) {
    return Intl.message(
      'It\'s time to take $medicineName ',
      name: 'itsTime',
      desc: '',
      args: [medicineName],
    );
  }

  /// `This medication has been confirmed to be taken.`
  String get confirmed {
    return Intl.message(
      'This medication has been confirmed to be taken.',
      name: 'confirmed',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation of taking the medication!`
  String get Confirmation {
    return Intl.message(
      'Confirmation of taking the medication!',
      name: 'Confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you took the medication {medicineName} ?`
  String AreYouSure(Object medicineName) {
    return Intl.message(
      'Are you sure you took the medication $medicineName ?',
      name: 'AreYouSure',
      desc: '',
      args: [medicineName],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
