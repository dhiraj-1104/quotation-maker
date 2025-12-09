import 'package:quotation_maker/feature/auth/domain/repository/auth_repository.dart';

class ReloadUseCase {
  final AuthRepository authRepo;

  ReloadUseCase({required this.authRepo});
  Future<void> call() => authRepo.reload();
}
