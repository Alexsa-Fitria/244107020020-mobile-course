import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

Dio hardenDio(Dio dio) {
  dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () {
      final client = HttpClient();
      client.badCertificateCallback = (_, _, _) => false;
      return client;
    },
  );
  return dio;
}
