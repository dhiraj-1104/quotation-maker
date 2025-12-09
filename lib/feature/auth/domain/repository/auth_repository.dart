import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> logInWithEmail(String email, String password);
  Future<UserEntity> registerWithEmail(String email, String password);
  Future<UserEntity?> getCachedUser();
  Future<void> forgotPassword(String email);
  Future<void> verifyEmail();
  Future<void> reload();
  Future<void> logout();
}
