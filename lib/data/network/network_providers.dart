import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_http_client.dart';
import 'app_http_client_dio.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 10),
      validateStatus: (status) =>
          status != null && (status >= 200 && status < 300),
    ),
  );
});

final appHttpClientProvider = Provider<AppHttpClient>((ref) {
  final dioInstance = ref.read(dioProvider);
  return AppHttpClientDio(dio: dioInstance);
});
