import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';
import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';

class RegisterWithEmailUseCase{
  final AuthRepository authRepo;
  RegisterWithEmailUseCase({required this.authRepo});

  Future<UserEntity> call(String email,String password) => authRepo.registerWithEmail(email, password);
}