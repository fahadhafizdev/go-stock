import 'package:dio/dio.dart';

import 'share_prefference_service.dart';

class CustomService {
  Future<Map<String, dynamic>> request({
    required String url,
    required Method method,
    bool withToken = true,
    Map<String, dynamic> params = const {},
    Map<String, dynamic> queryParameters = const {},
  }) async {
    final token =
        withToken ? await SharedPrefferenceService().getToken() : null;
    final dio = Dio(
      BaseOptions(
        contentType: Headers.jsonContentType,
        receiveTimeout: const Duration(seconds: 15),
        connectTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        headers: token == null ? null : {'Authorization': 'Bearer $token'},
      ),
    );

    try {
      final Response<dynamic> response;
      switch (method) {
        case Method.get:
          response = await dio.get(url, queryParameters: queryParameters);
        case Method.post:
          response = await dio.post(
            url,
            data: params,
            queryParameters: queryParameters,
          );
        case Method.put:
          response = await dio.put(
            url,
            data: params,
            queryParameters: queryParameters,
          );
        case Method.patch:
          response = await dio.patch(
            url,
            data: params,
            queryParameters: queryParameters,
          );
        case Method.delete:
          response = await dio.delete(
            url,
            data: params,
            queryParameters: queryParameters,
          );
      }
      return Map<String, dynamic>.from(response.data as Map);
    } on DioException catch (error) {
      final body = error.response?.data;
      final message = body is Map && body['message'] is String
          ? body['message'] as String
          : _connectionMessage(error);
      throw ApiException(message, error.response?.statusCode);
    }
  }

  String _connectionMessage(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return 'Koneksi ke server melebihi batas waktu.';
    }
    return 'Tidak dapat terhubung ke server.';
  }
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, this.statusCode);

  @override
  String toString() => message;
}

enum Method { get, post, put, patch, delete }
