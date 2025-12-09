import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';

class ForgotPasswordUseCase {
  final AuthRepository authRepo;
  ForgotPasswordUseCase({
    required this.authRepo
});
  Future<void> call(String email) => authRepo.forgotPassword(email);
}