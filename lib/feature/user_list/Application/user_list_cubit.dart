// lib/features/user_list/presentation/cubit/user_list_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_model.dart';
import 'package:flutter_webrtc_demo/feature/user_list/data/user_repository.dart';

part  'user_list_state.dart';
class UserListCubit extends Cubit<UserListState> {
  final UserRepository _userRepository;

  UserListCubit(this._userRepository) : super(UserListInitial());

  Future<void> fetchUsers() async {
    emit(UserListLoading());
    try {
      final users = await _userRepository.getUsers();
      emit(UserListLoaded(users));
    } catch (e) {
      emit(UserListError(e.toString()));
    }
  }
}
