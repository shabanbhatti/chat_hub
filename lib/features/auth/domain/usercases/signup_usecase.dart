import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:chat_app/core/shared%20domain/usercases/insert_user_usecase.dart';
import 'package:chat_app/features/auth/domain/repository/auth_repository.dart';

class SignupUsecase {
  final AuthRepository authRepository;
  final InsertUserUsecase insertUserUsecase;
  const SignupUsecase({
    required this.authRepository,
    required this.insertUserUsecase,
  });

  Future<void> call({
    required UserEntity userEntity,
    required String password,
  }) async {
    var userUid = await authRepository.signup(
      email: userEntity.email ?? '',
      password: password,
    );
    await insertUserUsecase(userEntity.copyWith(uid: userUid));
  }
}
