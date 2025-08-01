import 'package:crc_hr_app/data/models/api_state.dart';
import 'package:crc_hr_app/data/models/token.dart';
import 'package:crc_hr_app/data/models/user.dart';
import 'package:dio/dio.dart';

class AuthRepository {
  final Dio dio;

  AuthRepository(this.dio);

  Future<ApiState<Token>> login(String email, String password) async {
    try {
      final response = await dio.post(
        '/login',
        data: {'email': email, 'password': password},
      );

      return ApiState<Token>.fromJson(
        response.data,
        (json) => Token.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return ApiState(
        success: false,
        data: null,
        message: e.response?.data['message'] ?? 'Login failed',
      );
    }
  }

  Future<ApiState<User>> fetchCurrentUser() async {
    try {
      final response = await dio.get('/user');

      return ApiState<User>.fromJson(
        response.data,
        (json) => User.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return ApiState(
        success: false,
        data: null,
        message: e.response?.data['message'] ?? 'Get current user data failed',
      );
    }
  }
}
