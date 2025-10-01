// lib/features/user_list/data/repository/user_repository.dart
import 'package:flutter_webrtc_demo/feature/user_list/data/user_api_service.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_local_data_source.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_model.dart';

class UserRepository {
  final UserApiService _apiService;
  final UserLocalDataSource _localDataSource;

  UserRepository(this._apiService, this._localDataSource);

  Future<List<UserModel>> getUsers() async {
    try {
      final users = await _apiService.fetchUsers();
      await _localDataSource.cacheUsers(users); // Cache successful fetch
      return users;
    } catch (e) {
     
      final cachedUsers = await _localDataSource.getUsers();
      if (cachedUsers.isNotEmpty) {
        return cachedUsers;
      } else {
        throw Exception('Failed to load users and no cache available.');
      }
    }
  }
}
