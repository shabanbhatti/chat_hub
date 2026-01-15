import 'dart:io';

import 'package:chat_app/core/error/failure/failure.dart';
import 'package:chat_app/core/error/firebase%20exceptions/all_firebase_exceptions.dart';
import 'package:chat_app/core/error/firebase%20exceptions/firebase_exception.dart';
import 'package:chat_app/features/friends/data/remote%20datasource/friend_datasource.dart';
import 'package:chat_app/features/friends/domain/entity/friend_entity.dart';
import 'package:chat_app/features/friends/domain/repository/friends_repository.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FriendsRepositoryimpl implements FriendsRepository {
  final FriendDatasource friendDatasource;
  const FriendsRepositoryimpl({required this.friendDatasource});

  @override
  Future<void> addAllNonFriends({required String uid}) {
    try {
      return friendDatasource.addAllNonFriends(uid: uid);
    } on FirebaseException catch (e) {
      var exception = handleFirebaseException(e.code);
      throw FirebaseFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Stream<List<FriendEntity>> getAllNonFriends({required String uid}) {
    try {
      return friendDatasource
          .getAllNonFriends(uid: uid)
          .map((event) => event.map((e) => e.toEntity()).toList());
    } on FirebaseException catch (e) {
      var exception = handleFirebaseException(e.code);
      throw FirebaseFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<void> sendRequest(String senderUid, String personUid) async {
    try {
      await friendDatasource.sendFriendRequest(senderUid, personUid);
    } on FirebaseFunctionsException catch (e) {
      var message = handleAllFirebaseException(e.code);
      throw FirebaseFailure(message: message);
    } on FirebaseFailure catch (e) {
      var message = handleFirebaseException(e.message);
      throw FirebaseFailure(message: message);
    }
  }
}
