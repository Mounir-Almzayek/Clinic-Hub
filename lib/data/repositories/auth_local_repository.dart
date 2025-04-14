import '../../app/service/storage_service.dart';

class AuthLocalRepository {
  static const String _tokenKey = 'token';
  static const String _verifiedKey = 'verified';
  static const String _requireUserDataKey = 'requireUserData';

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
  static bool isUserDataRequired() {
    return StorageService.getBool(_requireUserDataKey) ?? false;
  }

  /// Clear authentication-related data
  static void clearAuthData() {
    StorageService.remove(_tokenKey);
    StorageService.remove(_verifiedKey);
    StorageService.remove(_requireUserDataKey);
  }
}
