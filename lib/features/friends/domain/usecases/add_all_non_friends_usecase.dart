import 'package:chat_app/features/friends/domain/repository/friends_repository.dart';

class AddAllNonFriendsUsecase {
  final FriendsRepository friendsRepository;
  const AddAllNonFriendsUsecase({required this.friendsRepository});

  Future<void> call({required String uid}) async {
    await friendsRepository.addAllNonFriends(uid: uid);
  }
}
