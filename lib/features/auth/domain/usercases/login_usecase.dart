import 'package:chat_app/features/auth/domain/repository/auth_repository.dart';

class LoginUsecase {
  final AuthRepository authRepository;

  const LoginUsecase({required this.authRepository});

  Future<String> call({required String email, required String password}) async {
    return await authRepository.login(email: email, password: password);
  }
}
