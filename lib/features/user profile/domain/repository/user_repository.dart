import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';

abstract class UserRepository {
  Future<void> insertUser(UserEntity userEntity);
  Future<UserEntity> getUser(String uid);
  Future<List<UserEntity>> getAllUser();
}
