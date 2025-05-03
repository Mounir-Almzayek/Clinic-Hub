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
    final name = (locale.countryCode?.isEmpty ?? false)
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

  /// `Just a Tap Away`
  String get JustATapAway {
    return Intl.message('Just a Tap Away',
        name: 'JustATapAway', desc: '', args: []);
  }

  /// `Skip the hassle. Start feeling better`
  String get SkipTheHassle {
    return Intl.message('Skip the hassle. Start feeling better',
        name: 'SkipTheHassle', desc: '', args: []);
  }

  /// `kip the Lines`
  String get SkipTheLines {
    return Intl.message('Skip the Lines',
        name: 'SkipTheLines', desc: '', args: []);
  }

  /// `Book Instantly from Your Phone`
  String get BookInstantly {
    return Intl.message('Book Instantly from Your Phone',
        name: 'BookInstantly', desc: '', args: []);
  }

  /// `Access Records`
  String get AccessRecords {
    return Intl.message('Access Records',
        name: 'AccessRecords', desc: '', args: []);
  }

  /// `No paperwork. Just tap to view`
  String get NoPaperwork {
    return Intl.message('No paperwork. Just tap to view',
        name: 'NoPaperwork', desc: '', args: []);
  }

  /// `Hello Mounier!`
  String get hello_ {
    return Intl.message('Hello Mounier!', name: 'hello_', desc: '', args: []);
  }

  /// `Completed`
  String get completed {
    return Intl.message('Completed', name: 'completed', desc: '', args: []);
  }

  /// `Not Completed`
  String get NotCompleted {
    return Intl.message('Not Completed',
        name: 'NotCompleted', desc: '', args: []);
  }

  /// `Daily Reminders`
  String get DailyReminders {
    return Intl.message('Daily Reminders',
        name: 'DailyReminders', desc: '', args: []);
  }

  /// `There are no medications to take.`
  String get NoMedications {
    return Intl.message('There are no medications to take.',
        name: 'NoMedications', desc: '', args: []);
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
