import 'dart:async';

import 'package:dio/dio.dart';
import 'package:pokemon_redo/core/exceptions.dart';
import 'package:pokemon_redo/data/network/app_http_client.dart';

class AppHttpClientDio implements AppHttpClient {
  AppHttpClientDio({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<String> get(Uri url) async {
    try {
      final response = await _dio.get<String>(
        url.toString(),
        options: Options(responseType: ResponseType.plain),
      );

      final statusCode = response.statusCode;

      final data = response.data;
      if (data == null) {
        throw ApiException(
          'The body is empty, the status code is $statusCode',
          statusCode: statusCode,
        );
      }

      return data;
    } on DioException catch (e) {
      throw switch (e.type) {
        DioExceptionType.badResponse => ApiException(
          "Server responded with an error",
          statusCode: e.response?.statusCode,
          body: e.response?.data,
        ),
        DioExceptionType.connectionTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.sendTimeout => CustomTimeoutException(),
        _ => NetworkException(e.message ?? 'Unexpected network error'),
      };
    }
  }
}
