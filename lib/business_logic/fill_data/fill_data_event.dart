import '../../app/enums/gender.dart';
import '../../data/models/fill_data_request.dart';

abstract class FillDataEvent {}

class SetFirstName extends FillDataEvent {
  final String firstName;
  SetFirstName(this.firstName);
}

class SetMiddleName extends FillDataEvent {
  final String middleName;
  SetMiddleName(this.middleName);
}

class SetLastName extends FillDataEvent {
  final String lastName;
  SetLastName(this.lastName);
}

class SetMotherName extends FillDataEvent {
  final String motherName;
  SetMotherName(this.motherName);
}

class SetBirthdate extends FillDataEvent {
  final String birthdate;
  SetBirthdate(this.birthdate);
}

class SetNationalNumber extends FillDataEvent {
  final String nationalNumber;
  SetNationalNumber(this.nationalNumber);
}

class SetGender extends FillDataEvent {
  final Gender gender;
  SetGender(this.gender);
}

class SendFillDataRequest extends FillDataEvent {
  final FillDataRequest request;
  SendFillDataRequest(this.request);
}

class ResetState extends FillDataEvent {
  final String firstName;
  final String middleName;
  final String lastName;
  final String motherName;
  final String birthdate;
  final String nationalNumber;
  final Gender gender;

  ResetState({
    this.firstName = '',
    this.middleName = '',
    this.lastName = '',
    this.motherName = '',
    this.birthdate = '',
    this.nationalNumber = '',
    this.gender = Gender.male,
  });
}
