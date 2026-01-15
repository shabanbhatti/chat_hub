import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';

abstract class ChatRepository {
  Future<List<UserEntity>> getAllUsers(
    String currentUserUid,
    String searchKeyword,
  );
}
