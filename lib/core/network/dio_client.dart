import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  late final Dio _dio;
  final int pageSize = 22;

  factory DioClient() {
    return _instance;
  }

  DioClient._internal() {
    const String apiKey = String.fromEnvironment('NEWS_API_KEY');

    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org/v2/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters.addAll({
            'apiKey': apiKey,
            'pageSize': pageSize,
          });
          return handler.next(options);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            if (error.type == DioExceptionType.connectionTimeout) {
              debugPrint("Check your internet connection.");
            } else if (error.response?.statusCode == 401) {
              debugPrint("API Key is invalid or expired.");
            }
          }
          return handler.next(error);
        },
      ),
    );

    // Only log networking in debug mode to keep the submission professional
    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(responseBody: true));
    }
  }

  Dio get dio => _dio;
}
