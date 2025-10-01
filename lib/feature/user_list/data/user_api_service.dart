// lib/features/user_list/data/api/user_api_service.dart
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_model.dart';

class UserApiService {
  final Dio _dio;
  UserApiService(this._dio);

  Future<List<UserModel>> fetchUsers() async {
    try {
      final Map<String, dynamic> responseMap = jsonDecode(jsonData);
      // final response = await _dio.get('/api/users?page=1');
      final List<dynamic> userListJson = responseMap['data'];
      return userListJson.map((json) => UserModel.fromJson(json)).toList();
    } catch (e) {
      // You can handle specific DioErrors here if needed
      throw Exception('Failed to fetch users from API');
    }
  }

  String jsonData = """
{
  "page": 1,
  "per_page": 6,
  "total": 12,
  "total_pages": 2,
  "data": [
    {
      "id": 1,
      "email": "george.bluth@reqres.in",
      "first_name": "George",
      "last_name": "Bluth",
      "avatar": "https://reqres.in/img/faces/1-image.jpg"
    },
    {
      "id": 2,
      "email": "janet.weaver@reqres.in",
      "first_name": "Janet",
      "last_name": "Weaver",
      "avatar": "https://reqres.in/img/faces/2-image.jpg"
    },
    {
      "id": 3,
      "email": "emma.wong@reqres.in",
      "first_name": "Emma",
      "last_name": "Wong",
      "avatar": "https://reqres.in/img/faces/3-image.jpg"
    },
    {
      "id": 4,
      "email": "eve.holt@reqres.in",
      "first_name": "Eve",
      "last_name": "Holt",
      "avatar": "https://reqres.in/img/faces/4-image.jpg"
    },
    {
      "id": 5,
      "email": "charles.morris@reqres.in",
      "first_name": "Charles",
      "last_name": "Morris",
      "avatar": "https://reqres.in/img/faces/5-image.jpg"
    },
    {
      "id": 6,
      "email": "tracey.ramos@reqres.in",
      "first_name": "Tracey",
      "last_name": "Ramos",
      "avatar": "https://reqres.in/img/faces/6-image.jpg"
    }
  ],
  "support": {
    "url": "https://reqres.in/#support-heading",
    "text": "To keep ReqRes free, contributions towards server costs are appreciated!"
  }
}
""";
}
