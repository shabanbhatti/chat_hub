import 'package:chat_app/features/friends/domain/entity/friend_entity.dart';
import 'package:chat_app/features/friends/domain/repository/friends_repository.dart';

class GetAllNonFriendsUsecase {
  final FriendsRepository friendsRepository;
  const GetAllNonFriendsUsecase({required this.friendsRepository});

  Stream<List<FriendEntity>> call(String uid) {
    return friendsRepository.getAllNonFriends(uid: uid);
  }
}
