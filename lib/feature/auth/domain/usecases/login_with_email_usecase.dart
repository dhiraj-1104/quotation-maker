import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';
import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';

class LoginWithEmailUseCase{
  final AuthRepository authRepo;
  LoginWithEmailUseCase({required this.authRepo});

  Future<UserEntity> call(String email,String password) => authRepo.logInWithEmail(email, password);
}