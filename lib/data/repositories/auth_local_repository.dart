import '../../app/enums/user_role.dart';
import '../../app/service/storage_service.dart';

class AuthLocalRepository {
  static const String _tokenKey = 'token';
  static const String _verifiedKey = 'verified';
  static const String _filledDataKey = 'filled_data';
  static const String _roleKey = 'role';

  /// Retrieve saved token
  static String retrieveToken() {
    String? tokenValue = StorageService.getString(_tokenKey);
    return tokenValue ?? "";
  }

  /// Save token to local storage
  static Future<void> saveToken(String token) async {
    await StorageService.setString(_tokenKey, token);
  }

  /// Check if user is verified
  static bool isUserVerified() {
    return StorageService.getBool(_verifiedKey) ?? false;
  }

  /// Check if user data is required
  static bool isFilledData() {
    return StorageService.getBool(_filledDataKey) ?? false;
  }

  /// Set whether user data is required
  static Future<void> setFilledData(bool required) async {
    await StorageService.setBool(_filledDataKey, required);
  }

  /// Save user role
  static Future<void> saveRole(UserRole role) async {
    await StorageService.setString(_roleKey, role.toString());
  }

  /// Retrieve user role
  static UserRole retrieveRole() {
    String? roleValue = StorageService.getString(_roleKey);
    if (roleValue == null || roleValue.isEmpty) {
      return UserRole.patient; // Default role
    }
    return UserRole.values.firstWhere(
      (role) => role.toString() == roleValue,
      orElse: () => UserRole.patient,
    );
  }

  /// Clear authentication-related data
  static void clearAuthData() {
    StorageService.remove(_tokenKey);
    StorageService.remove(_verifiedKey);
    StorageService.remove(_filledDataKey);
    StorageService.remove(_roleKey);
  }
}
