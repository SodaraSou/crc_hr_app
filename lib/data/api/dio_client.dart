import 'package:dio/dio.dart';
import 'package:crc_hr_app/data/api/auth_interceptor.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();

  factory DioClient() => _instance;

  late final Dio dio;

  DioClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: "http://localhost:8000/api",
        connectTimeout: const Duration(seconds: 3),
      ),
    );

    dio.interceptors.add(AuthInterceptor(dio: dio));
    dio.interceptors.add(LogInterceptor());
  }
}
