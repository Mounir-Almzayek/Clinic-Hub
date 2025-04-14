import 'package:dio/dio.dart';
import '../../models/api_response.dart';
import '../../repositories/auth_local_repository.dart';
import 'api_config.dart';
import 'dio_provider.dart';

/// Enum to specify the HTTP method used in a request.
/// - [get] for retrieving data.
/// - [post] for creating new data.
/// - [delete] for removing data.
/// - [put] for updating existing data.
/// - [patch] for partially updating data.
enum HTTPMethod { get, post, delete, put, patch }

/// Enum to specify the type of body sent:
/// - [data] for sending regular data (default)
/// - [formData] for sending form data
enum BodyType { data, formData }

/// Enum to specify the type of request:
/// - [request] for regular requests (default)
/// - [download] for download requests
enum RequestType { request, download }

/// Enum to specify the shape of the sent data:
/// - [map] to send a Map (default)
/// - [list] to send a List
/// - [none] to send null
enum DataShape { map, list, none }

/// Enum to specify whether the request requires authorization:
/// - [authorized] means the request requires a token
/// - [unauthorized] means the request does not require authorization
enum AuthorizationOption { authorized, unauthorized }

/// Extension that converts HTTPMethod enum values to their corresponding string representations.
extension HTTPMethodString on HTTPMethod {
  String get string {
    switch (this) {
      case HTTPMethod.get:
        return "get";
      case HTTPMethod.post:
        return "post";
      case HTTPMethod.delete:
        return "delete";
      case HTTPMethod.patch:
        return "patch";
      case HTTPMethod.put:
        return "put";
    }
  }
}

/// APIRequest class that constructs and sends HTTP requests.
class APIRequest {
  /// Returns the full URL by concatenating the base API URL and the endpoint path.
  String get fullUrl => APIConfig.appAPI + path;

  /// The endpoint path.
  String path;

  /// The HTTP method to be used.
  HTTPMethod method;

  /// Default headers for the request.
  Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// Additional headers to be merged with the default headers.
  Map<String, String>? additionalHeaders;

  /// Query parameters for the request.
  Map<String, String>? query;

  /// The body of the request.
  dynamic body;

  // New fields for request configuration:
  /// The type of body to be sent (default is BodyType.data).
  BodyType bodyType;

  /// The type of request (default is RequestType.request).
  RequestType requestType;

  /// The shape of the data being sent (default is DataShape.map).
  DataShape dataShape;

  /// Option to indicate if the request requires authorization.
  AuthorizationOption authorizationOption;

  /// The file URL for download requests.
  String? fileUrl;

  /// The save path for the downloaded file.
  String? savePath;

  String get token => AuthLocalRepository.retrieveToken();

  APIRequest({
    required this.path,
    required this.method,
    this.additionalHeaders,
    this.query,
    this.body,
    this.bodyType = BodyType.data,
    this.requestType = RequestType.request,
    this.dataShape = DataShape.map,
    this.authorizationOption = AuthorizationOption.authorized,
    this.fileUrl,
    this.savePath,
  }) {
    // Merge additional headers if provided.
    if (additionalHeaders != null) {
      headers.addAll(additionalHeaders!);
    }

    // Check for token if the request requires authorization.
    switch (authorizationOption) {
      case AuthorizationOption.authorized:
        headers['Authorization'] = "Bearer $token";
        break;
      case AuthorizationOption.unauthorized:
        break;
    }

    switch (method) {
      case HTTPMethod.get:
      case HTTPMethod.delete:
        dataShape = DataShape.none;
        break;
      case HTTPMethod.post:
      case HTTPMethod.put:
      case HTTPMethod.patch:
        break;
    }

    // Validate and adjust the body based on the expected data shape.
    switch (dataShape) {
      case DataShape.map:
        assert(
            body is Map, "Expected body to be a Map when using DataShape.map");
        break;
      case DataShape.list:
        assert(body is List,
            "Expected body to be a List when using DataShape.list");
        break;
      case DataShape.none:
        body = null;
        break;
    }

    // Convert body to FormData if required.
    switch (bodyType) {
      case BodyType.formData:
        body = FormData.fromMap(body);
        break;
      case BodyType.data:
        break;
    }

    // Ensure query parameters are initialized.
    query ??= {};

    // Validate fileUrl and savePath if the request type is a download.
    switch (requestType) {
      case RequestType.download:
        assert(fileUrl != null && fileUrl!.isNotEmpty,
            "File URL must be provided for download requests");
        assert(savePath != null && savePath!.isNotEmpty,
            "Save path must be provided for download requests");
        break;
      case RequestType.request:
        break;
    }
  }

  /// Sends the HTTP request using DioProvider.
  Future<ApiResponse> send({CancelToken? cancelToken}) {
    // If the request type is download, handle the response differently.
    if (requestType == RequestType.request) {
      return DioProvider.instance.request(
        this,
        cancelToken: cancelToken,
      );
    } else if (requestType == RequestType.download) {
      return DioProvider.instance.downloadFile(fileUrl!, savePath!);
    } else {
      // This block should not be reached.
      throw Exception("Invalid request type");
    }
  }
}
