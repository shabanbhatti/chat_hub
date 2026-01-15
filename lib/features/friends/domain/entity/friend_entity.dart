import 'package:equatable/equatable.dart';

class FriendEntity extends Equatable {
  final String? name;
  final String? email;
  final String? username;
  final String? userImage;
  final String? phoneNumber;
  final String? uid;
  final String? createdAt;
  final ManageFriendsEntityInFriendsEntity? manageFriends;
  const FriendEntity({
    this.email,
    this.manageFriends,
    this.createdAt,
    this.userImage,
    this.name,
    this.phoneNumber,
    this.uid,
    this.username,
  });

  FriendEntity copyWith({
    String? name,
    String? email,
    String? username,
    String? phoneNumber,
    String? uid,
    String? createdAt,
  }) {
    return FriendEntity(
      name: name ?? this.name,
      email: email ?? this.email,
      username: username ?? this.username,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      uid: uid ?? this.uid,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    name,
    userImage,
    username,
    email,
    createdAt,
    phoneNumber,
    uid,
  ];
}

class ManageFriendsEntityInFriendsEntity extends Equatable {
  final List<String>? pendingFriends;
  final List<String>? nonFriends;
  final List<String>? pendingRequests;
  final List<String>? friends;
  const ManageFriendsEntityInFriendsEntity({
    required this.friends,
    required this.nonFriends,
    required this.pendingFriends,
    required this.pendingRequests,
  });
  @override
  List<Object?> get props => [
    pendingFriends,
    nonFriends,
    pendingRequests,
    friends,
  ];
}
