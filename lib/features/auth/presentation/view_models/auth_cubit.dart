import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;
  bool isPasswordHidden = true;

  AuthCubit(this._authRepo) : super(AuthInitial());

  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    emit(AuthInitial());
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      await _authRepo.login(email: email, password: password);
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      await _authRepo.register(name: name, email: email, password: password);
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
  Future<void> logout() async {
  emit(AuthLoading());
  try {
    await _authRepo.logout();
    emit(AuthInitial());
  } catch (e) {
    emit(AuthFailure(e.toString()));
  }
}

}
