import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';

abstract class InsertUserUsecase {
  Future<void> call(UserEntity userEntity);
}
