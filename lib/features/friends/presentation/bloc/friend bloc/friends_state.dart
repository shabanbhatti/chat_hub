import 'package:chat_app/features/friends/domain/entity/friend_entity.dart';
import 'package:equatable/equatable.dart';

sealed class FriendsState extends Equatable {
  const FriendsState();
}

class InitialFriendsState extends FriendsState {
  const InitialFriendsState();
  @override
  List<Object?> get props => [];
}

class LoadingFriendsState extends FriendsState {
  const LoadingFriendsState();
  @override
  List<Object?> get props => [];
}

class LoadedFriendsState extends FriendsState {
  final List<FriendEntity> friendsList;
  const LoadedFriendsState({required this.friendsList});
  @override
  List<Object?> get props => [friendsList];
}

class ErrorFriendsState extends FriendsState {
  final String error;
  const ErrorFriendsState({required this.error});
  @override
  List<Object?> get props => [error];
}
