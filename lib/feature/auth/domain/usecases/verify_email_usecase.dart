import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';

class VerifyEmailUseCase {
  final AuthRepository authRepo;
  VerifyEmailUseCase({required this.authRepo});

  Future<void> call() => authRepo.verifyEmail();



}