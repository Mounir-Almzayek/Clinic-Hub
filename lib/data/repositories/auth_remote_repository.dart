import '../datasources/network/api_request.dart';
import '../models/api_response.dart';
import '../models/fill_data_request.dart';
import '../models/login_request.dart';
import '../models/verification_request.dart';
import '../models/verification_response.dart';

class AuthRemoteRepository {
  static Future<void> loginRequest({
    required LoginRequest loginRequest,
  }) async {
    final request = APIRequest(
      path: '/register',
      method: HTTPMethod.post,
      body: loginRequest.toJson(),
      authorizationOption: AuthorizationOption.unauthorized,
    );
     await request.send();
  }

  static Future<VerificationResponse> verifyUser({
    required VerificationRequest verifyUserRequest,
  }) async {
    final request = APIRequest(
      path: '/verify',
      method: HTTPMethod.post,
      body: verifyUserRequest.toJson(),
      authorizationOption: AuthorizationOption.unauthorized,
    );

    ApiResponse apiResponse = await request.send();
    return VerificationResponse.fromJson(apiResponse.data);
  }

  static Future<void> fillData({
    required FillDataRequest fillDataRequest,
  }) async {
    final request = APIRequest(
      path: '/fillData',
      method: HTTPMethod.post,
      body: fillDataRequest.toJson(),
    );

    await request.send();
  }

  static Future<void> logout() async {
    final request = APIRequest(
      path: '/logout',
      method: HTTPMethod.post,
    );

    await request.send();
  }
}
