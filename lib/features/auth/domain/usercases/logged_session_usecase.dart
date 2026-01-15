import 'package:chat_app/features/auth/domain/repository/auth_repository.dart';

class LoggedSessionUsecase {
  final AuthRepository authRepository;
  const LoggedSessionUsecase({required this.authRepository});

  Future<bool> call() async {
    return await authRepository.loggedSession();
  }
}
