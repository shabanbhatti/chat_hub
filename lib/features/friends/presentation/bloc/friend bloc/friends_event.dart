import 'package:chat_app/features/friends/domain/entity/friend_entity.dart';
import 'package:equatable/equatable.dart';

sealed class FriendsEvent extends Equatable {
  const FriendsEvent();
  @override
  List<Object?> get props => [];
}

class AddAllNonFriends extends FriendsEvent {
  const AddAllNonFriends();
}

class StartListeningNonFriendsEvent extends FriendsEvent {
  const StartListeningNonFriendsEvent();
}

class GetAllNonFriendEvent extends FriendsEvent {
  final List<FriendEntity> friendsList;
  const GetAllNonFriendEvent({required this.friendsList});
  @override
  List<Object?> get props => [friendsList];
}

class SendRequestEvent extends FriendsEvent {
  final String uid;
  const SendRequestEvent({required this.uid});
  @override
  List<Object?> get props => [uid];
}
