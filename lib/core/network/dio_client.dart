import 'package:dio/dio.dart';
import '../constants/api_endpoints.dart';
import '../errors/exceptions.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.addAll([
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
      ),
    ]);
  }

  Future<Response> get(
      String path, {
        Map<String, dynamic>? queryParams,
      }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParams,
      );
      return response;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException(message: 'Connection timeout');
      }
      if (e.type == DioExceptionType.connectionError) {
        throw NetworkException(message: 'No internet connection');
      }
      if (e.type == DioExceptionType.unknown) {
        throw NetworkException(message: 'Network error: ${e.message}');
      }
      throw ServerException(
        message: e.response?.statusMessage ?? e.message ?? 'Server error',
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}