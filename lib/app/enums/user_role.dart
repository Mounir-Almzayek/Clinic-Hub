enum UserRole {
  user,
  doctor;

  @override
  String toString() {
    switch (this) {
      case UserRole.user:
        return 'user';
      case UserRole.doctor:
        return 'doctor';
    }
  }
}
