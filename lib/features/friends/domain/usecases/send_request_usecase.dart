import 'package:chat_app/features/friends/domain/repository/friends_repository.dart';

class SendRequestUsecase {
  final FriendsRepository friendsRepository;
  const SendRequestUsecase({required this.friendsRepository});

  Future<void> call(String senderUid, String personUid) async {
    await friendsRepository.sendRequest(senderUid, personUid);
  }
}
