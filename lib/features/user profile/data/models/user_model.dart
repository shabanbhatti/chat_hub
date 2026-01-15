import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';

class UserModel {
  final String? name;
  final String? email;
  final String? username;
  final String? userImage;
  final String? phoneNumber;
  final String? uid;
  final String? createdAt;
  final ManageFriendsModel? manageFriends;
  const UserModel({
    this.email,
    this.manageFriends,
    this.createdAt,
    this.name,
    this.userImage,
    this.phoneNumber,
    this.uid,
    this.username,
  });

  factory UserModel.fromFirebase(Map<String, dynamic> map) {
    return UserModel(
      createdAt: map['created_at'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      userImage: map['user_img'] ?? '',
      phoneNumber: map['phone_no'] ?? '',
      uid: map['uid'],
      username: map['username'],
      manageFriends: ManageFriendsModel.fromFirebase(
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

  UserEntity toEntity() {
    return UserEntity(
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
}

class ManageFriendsModel {
  final List<String>? pendingFriends;
  final List<String>? nonFriends;
  final List<String>? pendingRequests;
  final List<String>? friends;
  const ManageFriendsModel({
    required this.friends,
    required this.nonFriends,
    required this.pendingFriends,
    required this.pendingRequests,
  });

  factory ManageFriendsModel.fromFirebase(Map<String, dynamic> map) {
    return ManageFriendsModel(
      friends: List.from(map['friends'] ?? []),
      nonFriends: List.from(map['non_friends'] ?? []),
      pendingFriends: List.from(map['pending_friends'] ?? []),
      pendingRequests: List.from(map['pending_requests'] ?? []),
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

  ManageFriendsEntity toEntity() {
    return ManageFriendsEntity(
      friends: friends,
      nonFriends: nonFriends,
      pendingFriends: pendingFriends,
      pendingRequests: pendingRequests,
    );
  }
}
