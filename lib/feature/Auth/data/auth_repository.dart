// lib/features/auth/data/repository/auth_repository.dart

import 'package:flutter_webrtc_demo/feature/Auth/data/auth_api_service.dart';

class AuthRepository {
  final AuthApiService _apiService;

  AuthRepository(this._apiService);

  Future<String> login(String email, String password) {
    // You could add extra logic here, like saving the token
    return _apiService.login(email, password);
  }
}
