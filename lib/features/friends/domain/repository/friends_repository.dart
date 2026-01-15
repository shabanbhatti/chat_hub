import 'package:chat_app/features/friends/domain/entity/friend_entity.dart';

abstract class FriendsRepository {
  Future<void> addAllNonFriends({required String uid});
  Stream<List<FriendEntity>> getAllNonFriends({required String uid});
  Future<void> sendRequest(String senderUid, String personUid);
}
