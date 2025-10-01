// lib/features/user_list/presentation/cubit/user_list_state.dart

part of 'user_list_cubit.dart';
abstract class UserListState extends Equatable {
  const UserListState();
  @override
  List<Object> get props => [];
}

class UserListInitial extends UserListState {}

class UserListLoading extends UserListState {}

class UserListLoaded extends UserListState {
  final List<UserModel> users;
  const UserListLoaded(this.users);

  @override
  List<Object> get props => [users];
}

class UserListError extends UserListState {
  final String error;
  const UserListError(this.error);

  @override
  List<Object> get props => [error];
}
