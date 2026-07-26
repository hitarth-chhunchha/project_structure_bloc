import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_setup/features/auth/data/repository/auth_repository.dart';
import 'package:project_setup/features/auth/state/login_state.dart';
import 'package:project_setup/network/api_exceptions.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _authRepository;

  LoginCubit(this._authRepository) : super(LoginInitial());

  Future<void> submitLogin({required String email, required String password}) async {
    emit(LoginLoading());
    try {
      final user = await _authRepository.login(email: email, password: password);
      emit(LoginSuccess(user));
    } on ApiException catch (e) {
      emit(LoginError(e));
    } catch (e) {
      emit(LoginError(ApiException(message: e.toString())));
    }
  }
}
