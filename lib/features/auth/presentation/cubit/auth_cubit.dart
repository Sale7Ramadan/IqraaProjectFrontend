import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iqra_equestrian_schools/core/network/api_exception.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/entities/auth_user.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/repositories/auth_repository.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/usecases/login_usecase.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/usecases/logout_usecase.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/usecases/register_usecase.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
    required AuthRepository authRepository,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _logoutUseCase = logoutUseCase,
       _authRepository = authRepository,
       super(const AuthState.initial());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final AuthRepository _authRepository;

  Future<void> checkAuthStatus() async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));
    try {
      final user = await _authRepository.restoreSession();
      if (user == null) {
        emit(
          state.copyWith(status: AuthStatus.unauthenticated, clearUser: true),
        );
        return;
      }
      emit(state.copyWith(status: AuthStatus.authenticated, user: user));
    } catch (_) {
      await _authRepository.clearSession();
      emit(state.copyWith(status: AuthStatus.unauthenticated, clearUser: true));
    }
  }

  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));
    try {
      final response = await _loginUseCase(
        username: username,
        password: password,
      );
      emit(
        state.copyWith(status: AuthStatus.authenticated, user: response.user),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          clearUser: true,
          message: _messageFromError(error),
        ),
      );
    }
  }

  Future<void> register({
    required String username,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));
    try {
      final message = await _registerUseCase(
        username: username,
        password: password,
      );
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          clearUser: true,
          message: message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          clearUser: true,
          message: _messageFromError(error),
        ),
      );
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));
    try {
      await _logoutUseCase();
    } finally {
      emit(state.copyWith(status: AuthStatus.unauthenticated, clearUser: true));
    }
  }

  Future<void> forceLogout() async {
    await _authRepository.clearSession();
    emit(
      state.copyWith(
        status: AuthStatus.unauthenticated,
        clearUser: true,
        message: 'انتهت الجلسة، يرجى تسجيل الدخول مرة أخرى',
      ),
    );
  }

  String _messageFromError(Object error) {
    if (error is ApiException) return error.message;
    return 'حدث خطأ غير متوقع';
  }
}
