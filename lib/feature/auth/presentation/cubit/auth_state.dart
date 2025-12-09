import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';

class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final UserEntity user;
  AuthAuthenticated({required this.user});
}

class AuthUnauthenticated extends AuthState {
  AuthUnauthenticated();
}

class AuthError extends AuthState {
  final String errorMessage;
  AuthError({required this.errorMessage});
}

class AuthMessage extends AuthState {
  final String msg;
  AuthMessage({required this.msg});
}
