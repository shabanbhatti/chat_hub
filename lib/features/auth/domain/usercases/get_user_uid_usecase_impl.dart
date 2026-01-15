import 'package:chat_app/core/shared%20domain/usercases/get_user_uid_usercase.dart';
import 'package:chat_app/features/auth/domain/repository/auth_repository.dart';

class GetUserUidUsecaseImpl implements GetUserUidUsecase {
  final AuthRepository authRepository;
  const GetUserUidUsecaseImpl({required this.authRepository});

  @override
  Future<String> call() async {
    return await authRepository.getUserUid();
  }
}
