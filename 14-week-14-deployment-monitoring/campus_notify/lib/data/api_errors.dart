import 'package:dio/dio.dart';

String friendlyApiError(Object e) {
  if (e is DioException) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return 'Koneksi lambat, coba lagi.';
      case DioExceptionType.connectionError:
        return 'Tidak ada koneksi internet.';
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        if (code == 401) return 'Sesi habis, silakan login ulang.';
        if (code == 404) return 'Data tidak ditemukan.';
        return 'Server error ($code).';
      default:
        return 'Terjadi kesalahan. Coba lagi.';
    }
  }
  return e.toString();
}
