// lib/services/api_service.dart
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_webrtc_demo/core/di/injector.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  final Dio _dio;

  ApiService() : _dio = Dio(BaseOptions(baseUrl: 'https://reqres.in/api/'));

  Future<String> login(String email, String password) async {
    try {
      if (email == 'Abc@gmail.com' && password == 'Abc@1234') {
        return 'hardcoded_token';
      }else{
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

  Future<List<UserModel>> fetchUsers({int page = 1}) async {
    final resp = await _dio.get('users', queryParameters: {'page': page});
    final data = resp.data;
    final List users = data['data'] as List;
    return users.map((e) => UserModel.fromJson(e)).toList();
  }

  // Caching helpers
  SharedPreferences get _prefs => sl<SharedPreferences>();

  Future<void> cacheUsers(List<UserModel> users) async {
    final json = users.map((u) => u.toJson()).toList();
    await _prefs.setString('cached_users', jsonEncode(json));
  }

  List<UserModel> getCachedUsers() {
    final s = _prefs.getString('cached_users');
    if (s == null) return [];
    final List parsed = jsonDecode(s) as List;
    return parsed
        .map((e) => UserModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
