import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc_demo/feature/Auth/data/auth_repository.dart';
// ... import your repository

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(AuthInitial());

  Future<void> login(String email, String password) async {
   
    emit(AuthLoading());
    try {
      // Hardcoded credentials as per ReqRes API mock
      // eve.holt@reqres.in | cityslicka
      final token = await _authRepository.login(email, password);
      if (token != null) {
        emit(AuthSuccess(token));
      } 
      // else {
      //   emit(AuthFailure('Invalid credentials'));
      // }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  void logout() {
    emit(AuthInitial());
  }
}
