/*import 'package:digital_bank/core/config/api_config.dart';
import 'package:digital_bank/core/config/dio_config.dart';
import 'package:dio/dio.dart';


class AuthService {
  AuthService(this.dio);
  final Dio dio;

  Future<Response> login(String mobileNumberOrEmail, String password) async {
    return dio.post(
      ApiConfig.login,
      data: {'mobileNumberOrEmail': mobileNumberOrEmail, 'password': password},
    );
  }

  Future<Response> register(String mobileNumber, String password) async {
    return dio.post(
      ApiConfig.register,
      data: {'mobileNumber': mobileNumber, 'password': password},
    );
  }

  Future<Response> getCurrentUser() async {
    return dio.get(ApiConfig.me);
  }

  Future<Response> logout(String refreshToken) async {
    return dio.post(
      ApiConfig.logout,
      data: {'refreshToken': refreshToken},
    );
  }

  Future<Response> refresh(String refreshToken) async {
    return dio.post(
      ApiConfig.refresh,
      data: {'refreshToken': refreshToken},
    );
  }
}
*/