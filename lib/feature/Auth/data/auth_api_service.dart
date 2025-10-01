// lib/features/auth/data/api/auth_api_service.dart
import 'package:dio/dio.dart';

class AuthApiService {
  final Dio _dio;
  AuthApiService(this._dio);

  Future<String> login(String email, String password) async {
    try {
      if (email == 'Abc@gmail.com' && password == 'Abc@1234') {
        return 'hardcoded_token';
      } else {
        throw Exception('Invalid credentials');
      }
      // final resp = await _dio.post(
      //   'login',
      //   data: {'email': email, 'password': password},
      // );
      // final token = resp.data['token'] as String?;
      // if (token == null) throw Exception('No token in response');
      // return token;
    } catch (e) {
      throw Exception('Login failed');
    }
  }
}
