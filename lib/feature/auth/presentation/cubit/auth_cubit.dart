import 'dart:async';
import 'dart:developer';

import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';
import 'package:quotation_maker/feature/auth/domain/failures/auth_failure.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/get_cached_user_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/login_with_email_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/logout_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/register_with_email_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/reload_usecase.dart';
import 'package:quotation_maker/feature/auth/domain/usecases/verify_email_usecase.dart';
import 'package:quotation_maker/feature/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginWithEmailUseCase _loginWithEmailUseCase;
  final RegisterWithEmailUseCase _registerWithEmailUseCase;
  final GetCachedUserUseCase _getCachedUserUseCase;
  final LogoutUseCase _logoutUseCase;
  final VerifyEmailUseCase _verifyEmailUseCase;
  final ReloadUseCase _reloadUseCase;
  final ForgotPasswordUseCase _forgotPasswordUseCase;
  AuthCubit({
    required loginWithEmailUseCase,
    required registerWithEmailUseCase,
    required getCachedUserUseCase,
    required logoutUseCase,
    required verifyEmailUseCase,
    required forgotPasswordUseCase,
    required reloadUseCase,
  }) : _loginWithEmailUseCase = loginWithEmailUseCase,
       _registerWithEmailUseCase = registerWithEmailUseCase,
       _getCachedUserUseCase = getCachedUserUseCase,
       _logoutUseCase = logoutUseCase,
       _verifyEmailUseCase = verifyEmailUseCase,
       _forgotPasswordUseCase = forgotPasswordUseCase,
       _reloadUseCase = reloadUseCase,
       super(AuthInitial());

  @override
  void emit(state) {
    log("Cubit emitted: $state");
    super.emit(state);
  }

  Future<void> loginWithEmail(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await _loginWithEmailUseCase(email, password);
      emit(AuthAuthenticated(user: user));
    } on AuthFailure catch (e) {
      try {
        emit(AuthError(errorMessage: e.toString()));
      } catch (s) {
        emit(AuthError(errorMessage: "Something went wrong"));
      }
    }
  }

  Future<void> registerWithEmail(String email, String password) async {
    emit(AuthLoading());
    try {
      await _registerWithEmailUseCase(email, password);
      log("user register successfully");
      emit(
        AuthMessage(
          msg: "Account Created Successfully!Login with the credentials.",
        ),
      );
    } on AuthFailure catch (e) {
      log(e.toString());
      log(e.message);
      emit(AuthError(errorMessage: e.message));
    } catch (e) {
      emit(AuthError(errorMessage: "Something went wrong"));
    }
  }

  Future<void> autoLogin() async {
    emit(AuthLoading());
    try {
      final user = await _getCachedUserUseCase();
      if (user == null) {
        emit(AuthUnauthenticated());
      } else {
        emit(AuthAuthenticated(user: user));
        log("User Login Successfully");
      }
    } on AuthFailure catch (e) {
      emit(AuthError(errorMessage: e.message));
    } catch (e) {
      emit(AuthError(errorMessage: "Something went wrong"));
    }
  }

  Future<void> verifyEmail() async {
    emit(AuthLoading());
    try {
      await _verifyEmailUseCase();
    } on AuthFailure catch (e) {
      emit(AuthError(errorMessage: e.message));
    } catch (e) {
      emit(AuthError(errorMessage: "Something went Wrong"));
    }
  }

  Future<void> forgotPassword(String email) async {
    emit(AuthLoading());
    try {
      await _forgotPasswordUseCase(email);
      emit(AuthMessage(msg: "Reset Link Send Successfully"));
    } on AuthFailure catch (e) {
      emit(AuthError(errorMessage: e.toString()));
    } catch (e) {
      emit(AuthError(errorMessage: "Something went wromg"));
    }
  }

  Future<void> reload(UserEntity user) async {
    emit(AuthLoading());
    try {
      await _reloadUseCase();
      emit(AuthAuthenticated(user: user));
    } on AuthFailure catch (e) {
      emit(AuthError(errorMessage: e.message));
    } catch (e) {
      emit(AuthError(errorMessage: "Something went Wrong"));
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());
    try {
      await _logoutUseCase();
      emit(AuthMessage(msg: "Logout Successfully"));
    } on AuthFailure catch (e) {
      emit(AuthError(errorMessage: e.message));
    } catch (e) {
      emit(AuthError(errorMessage: "Something went Wrong"));
    }
  }
}
