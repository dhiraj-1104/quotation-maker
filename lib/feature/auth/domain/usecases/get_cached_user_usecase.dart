import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';
import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';

class GetCachedUserUseCase{
  final AuthRepository authRepo;
  GetCachedUserUseCase({required this.authRepo});

  Future<UserEntity?> call() => authRepo.getCachedUser();
}