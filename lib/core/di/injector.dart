import 'package:flutter_webrtc_demo/core/service/api_service.dart';
import 'package:flutter_webrtc_demo/feature/Auth/Application/auth_cubit.dart';
import 'package:flutter_webrtc_demo/feature/Auth/Application/login_state.dart';
import 'package:flutter_webrtc_demo/feature/Auth/data/auth_api_service.dart';
import 'package:flutter_webrtc_demo/feature/Auth/data/auth_repository.dart';
import 'package:flutter_webrtc_demo/feature/user_list/Application/user_list_cubit.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_api_service.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_local_data_source.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ... import your repositories, cubits, etc.

final sl = GetIt.instance; // sl stands for Service Locator

Future<void> initializeDependencies() async {
  // Dio Client
  sl.registerSingleton<Dio>(Dio(BaseOptions(baseUrl: 'https://reqres.in/api')));

  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);

  final api = ApiService();
  sl.registerSingleton<ApiService>(api);

  sl.registerSingleton<AuthApiService>(AuthApiService(sl()));
  sl.registerSingleton<UserApiService>(UserApiService(sl()));
  // Repositories
  sl.registerSingleton<AuthRepository>(AuthRepository(sl()));

  // DataSources (for caching)
  sl.registerSingleton<UserLocalDataSource>(UserLocalDataSource());

  sl.registerSingleton<UserRepository>(UserRepository(sl(), sl()));
  // Cubits
  sl.registerFactory(() => AuthCubit(sl<AuthRepository>()));
  sl.registerFactory(() => LoginCubit(sl<AuthRepository>()));
  sl.registerFactory(() => UserListCubit(sl<UserRepository>()));
}
