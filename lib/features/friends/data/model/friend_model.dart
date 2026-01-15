import 'package:chat_app/features/friends/domain/entity/friend_entity.dart';
import 'package:equatable/equatable.dart';

class FriendModel extends Equatable {
  final String? name;
  final String? email;
  final String? username;
  final String? userImage;
  final String? phoneNumber;
  final String? uid;
  final String? createdAt;
  final ManageFriendsModelInFriendModel? manageFriends;
  const FriendModel({
    this.email,
    this.manageFriends,
    this.createdAt,
    this.name,
    this.userImage,
    this.phoneNumber,
    this.uid,
    this.username,
  });

  factory FriendModel.fromFirebase(Map<String, dynamic> map) {
    return FriendModel(
      createdAt: map['created_at'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      userImage: map['user_img'] ?? '',
      phoneNumber: map['phone_no'] ?? '',
      uid: map['uid'],
      username: map['username'],
      manageFriends: ManageFriendsModelInFriendModel.fromFirebase(
        map['manage_friends'] ?? {},
      ),
    );
  }

  Map<String, dynamic> toFirebase() {
    return {
      'created_at': createdAt ?? DateTime.now().toString(),
      'email': email,
      'name': name,
      'phone_no': phoneNumber,
      'user_img': userImage ?? '',
      'uid': uid,
      'username': username,
      'manage_friends': manageFriends?.toFirebase(),
    };
  }

  FriendEntity toEntity() {
    return FriendEntity(
      createdAt: createdAt,
      email: email,
      name: name,
      userImage: userImage,
      phoneNumber: phoneNumber,
      uid: uid,
      username: username,
      manageFriends: manageFriends?.toEntity(),
    );
  }

  @override
  List<Object?> get props => [
    createdAt,
    email,
    name,
    userImage,
    phoneNumber,
    uid,
    username,
    manageFriends,
  ];
}

class ManageFriendsModelInFriendModel extends Equatable {
  final List<String>? pendingFriends;
  final List<String>? nonFriends;
  final List<String>? pendingRequests;
  final List<String>? friends;
  const ManageFriendsModelInFriendModel({
    required this.friends,
    required this.nonFriends,
    required this.pendingFriends,
    required this.pendingRequests,
  });

  factory ManageFriendsModelInFriendModel.fromFirebase(
    Map<String, dynamic> map,
  ) {
    return ManageFriendsModelInFriendModel(
      friends: List<String>.from(map['friends'] ?? []),
      nonFriends: List<String>.from(map['non_friends'] ?? []),
      pendingFriends: List<String>.from(map['pending_friends'] ?? []),
      pendingRequests: List<String>.from(map['pending_requests'] ?? []),
    );
  }

  Map<String, dynamic> toFirebase() {
    return {
      'friends': friends,
      'non_friends': nonFriends,
      'pending_friends': pendingFriends,
      'pending_requests': pendingRequests,
    };
  }

  ManageFriendsEntityInFriendsEntity toEntity() {
    return ManageFriendsEntityInFriendsEntity(
      friends: friends,
      nonFriends: nonFriends,
      pendingFriends: pendingFriends,
      pendingRequests: pendingRequests,
    );
  }

  @override
  List<Object?> get props => [
    pendingFriends,
    pendingRequests,
    nonFriends,
    friends,
  ];
}
