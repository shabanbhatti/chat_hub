import 'package:chat_app/core/shared%20domain/usercases/signout_usecase.dart';
import 'package:chat_app/features/auth/domain/repository/auth_repository.dart';

class SignoutUsecaseImpl implements SignoutUsecase {
  final AuthRepository authRepository;
  const SignoutUsecaseImpl({required this.authRepository});

  @override
  Future<void> call() async {
    await authRepository.signOut();
  }
}
