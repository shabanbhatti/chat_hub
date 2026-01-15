import 'package:chat_app/features/auth/domain/repository/auth_repository.dart';

class ForgotPasswordUsecase {
  final AuthRepository authRepository;
  const ForgotPasswordUsecase({required this.authRepository});

  Future<void> call({required String email}) async {
    await authRepository.forgotPassword(email: email);
  }
}
