import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:chat_app/core/shared%20domain/usercases/insert_user_usecase.dart';
import 'package:chat_app/features/user%20profile/domain/repository/user_repository.dart';

class InsertUserUsecaseImpl implements InsertUserUsecase {
  final UserRepository userRepository;
  const InsertUserUsecaseImpl({required this.userRepository});

  @override
  Future<void> call(UserEntity userEntity) async {
    return userRepository.insertUser(userEntity);
  }
}
