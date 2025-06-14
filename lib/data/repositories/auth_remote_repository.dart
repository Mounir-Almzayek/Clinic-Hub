import '../datasources/network/api_request.dart';
import '../models/api_response.dart';
import '../models/fill_data_request.dart';
import '../models/login_request.dart';
import '../models/verification_request.dart';

class AuthRemoteRepository {
  static Future<ApiResponse> loginRequest({
    required LoginRequest loginRequest,
  }) async {
    final request = APIRequest(
      path: '/requestOtp',
      method: HTTPMethod.post,
      body: loginRequest.toJson(),
      authorizationOption: AuthorizationOption.unauthorized,
    );
     return await request.send();
  }

  static Future<ApiResponse> verifyUser({
    required VerificationRequest verifyUserRequest,
  }) async {
    final request = APIRequest(
      path: '/verify',
      method: HTTPMethod.post,
      body: verifyUserRequest.toJson(),
      authorizationOption: AuthorizationOption.unauthorized,
    );

    return await request.send();
  }

  static Future<ApiResponse> fillData({
    required FillDataRequest fillDataRequest,
  }) async {
    final request = APIRequest(
      path: '/patient',
      method: HTTPMethod.post,
      body: fillDataRequest.toJson(),
    );

    return await request.send();
  }

  static Future<ApiResponse> logout() async {
    final request = APIRequest(
      path: '/logout',
      method: HTTPMethod.post,
    );

    return await request.send();
  }
}
