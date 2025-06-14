enum UserRole {
  patient,
  doctor;

  @override
  String toString() {
    switch (this) {
      case UserRole.patient:
        return 'patient';
      case UserRole.doctor:
        return 'doctor';
    }
  }
}
