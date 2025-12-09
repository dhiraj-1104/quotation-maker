import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';

class LogoutUseCase{
  final AuthRepository authRepo;
  LogoutUseCase({required this.authRepo});

  Future<void> call() async{
    await authRepo.logout();
  }
}