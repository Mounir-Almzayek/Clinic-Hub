import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../app/utils/app_exception.dart';
import '../../models/api_response.dart';
import 'api_config.dart';
import 'api_request.dart';

class DioProvider {
  static const requestTimeout = Duration(seconds: 20);
  final Dio _dio;

  static final DioProvider instance = DioProvider._internal();
  factory DioProvider() => instance;

  DioProvider._internal()
      : _dio = Dio(
          BaseOptions(
            baseUrl: APIConfig.appAPI,
            connectTimeout: requestTimeout,
            receiveTimeout: requestTimeout,
          ),
        ) {
    _initializeInterceptors();
  }

  void _initializeInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (kDebugMode) {
            print("REQUEST[${options.method}] => PATH: ${options.path}");
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            print(
                "RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}");
          }
          return handler.next(response);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            print(
                "ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}");
          }
          return handler.next(error);
        },
      ),
    );

    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (object) {
          if (kDebugMode) print(object);
        },
      ),
    );
  }

  Future<ApiResponse> request(APIRequest request, {CancelToken? cancelToken}) async {
    try {
      dynamic data = request.body;

      if (data is Map<String, dynamic> &&
          data.values.any((element) => element is MultipartFile)) {
        data = FormData.fromMap(data);
      }

      final response = await _dio.request(
        request.fullUrl,
        data: data,
        cancelToken: cancelToken,
        options: Options(
          method: request.method.string.toUpperCase(),
          headers: request.headers,
        ),
        queryParameters: request.query,
      );

      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      throw Exception('Unexpected error occurred: $e');
    }
  }

  Future<ApiResponse> downloadFile(String fileUrl, String savePath,
      {Function(int, int)? onProgress}) async {
    try {
      Response response = await _dio.download(
        fileUrl,
        savePath,
        onReceiveProgress: (received, total) {
          if (onProgress != null) {
            onProgress(received, total);
          }
          if (total != -1) {
            if (kDebugMode) {
              print(
                  "Progress: ${(received / total * 100).toStringAsFixed(0)}%");
            }
          }
        },
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleDioException(e);
    } catch (e) {
      throw Exception('Unexpected error occurred: $e');
    }
  }

  dynamic _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.cancel:
        throw FetchDataException(
            statusCode: 499,
            errorCode: 'request-cancelled',
            message: "Request was cancelled by the user.");

      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw TimeOutException(
            statusCode: 408,
            errorCode: 'timeout',
            message: "Request timed out. Please try again later.");

      case DioExceptionType.connectionError:
        if (e.error is SocketException) {
          throw FetchDataException(
              statusCode: 503,
              errorCode: 'no-internet',
              message: "No Internet connection. Please check your network.");
        } else {
          HttpStatus.seeOther;
          throw FetchDataException(
              statusCode: 500,
              errorCode: 'connection-error',
              message: "Connection error: ${e.error}");
        }

      case DioExceptionType.badCertificate:
        throw FetchDataException(
            statusCode: 495,
            errorCode: 'bad-certificate',
            message: "Bad certificate error occurred.");

      case DioExceptionType.badResponse:
        if (e.response != null) {
          return _handleResponse(e.response!);
        } else {
          throw FetchDataException(
              statusCode: 500,
              errorCode: 'bad-response',
              message: "Bad response error without response data.");
        }

      case DioExceptionType.unknown:
        throw FetchDataException(
            statusCode: 500,
            errorCode: 'unknown-error',
            message: "Unknown error occurred: ${e.message}");
    }
  }

  dynamic _handleResponse(Response response) {
    final int statusCode = response.statusCode ?? 0;

    final ApiResponse apiResponse = ApiResponse.fromJson(response.data);

    final errorCode = apiResponse.error ?? 'unknown-error';
    final errorMessage = apiResponse.message ?? 'Unexpected error occurred';

    switch (statusCode) {
      case 200:
      case 201:
      case 202:
      case 204:
        return apiResponse;

      case 400:
        throw BadRequestException(
          statusCode: statusCode,
          errorCode: errorCode,
          message: errorMessage,
        );
      case 401:
        throw UnauthorisedException(
          statusCode: statusCode,
          errorCode: errorCode,
          message: errorMessage,
        );
      case 403:
        throw ForbiddenException(
          statusCode: statusCode,
          errorCode: errorCode,
          message: errorMessage,
        );
      case 404:
        throw NotFoundException(
          statusCode: statusCode,
          errorCode: errorCode,
          message: errorMessage,
        );
      case 405:
        throw MethodNotAllowedException(
          statusCode: statusCode,
          errorCode: errorCode,
          message: errorMessage,
        );
      case 422:
        throw UnprocessableEntityException(
          statusCode: statusCode,
          errorCode: errorCode,
          message: errorMessage,
        );
      case 429:
        throw TooManyRequestsException(
          statusCode: statusCode,
          errorCode: errorCode,
          message: errorMessage,
        );
      case 500:
        throw FetchDataException(
          statusCode: statusCode,
          errorCode: errorCode,
          message: "Internal Server Error: $errorMessage",
        );
      default:
        throw FetchDataException(
          statusCode: statusCode,
          errorCode: 'unknown',
          message: "Unexpected error with status code: $statusCode",
        );
    }
  }
}
