import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repository.dart';

class GetAllUsersUsercase {
  final ChatRepository chatRepository;
  const GetAllUsersUsercase({required this.chatRepository});

  Future<List<UserEntity>> call(
    String currentUserUid,
    String searchKeyword,
  ) async {
    return await chatRepository.getAllUsers(currentUserUid, searchKeyword);
  }
}
