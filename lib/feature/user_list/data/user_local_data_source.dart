// lib/features/user_list/data/local/user_local_data_source.dart
import 'dart:convert';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserLocalDataSource {
  static const _usersCacheKey = 'CACHED_USERS';

  Future<void> cacheUsers(List<UserModel> users) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> userListJson = users
        .map((user) => user.toJson())
        .toList();
    await prefs.setString(_usersCacheKey, json.encode(userListJson));
  }

  Future<List<UserModel>> getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_usersCacheKey);

    if (jsonString != null) {
      final List<dynamic> userListJson = json.decode(jsonString);
      return userListJson.map((json) => UserModel.fromJson(json)).toList();
    } else {
      // Return an empty list if no cache is found
      return [];
    }
  }
}
