import 'dart:developer';

import 'package:chat_app/features/friends/data/model/friend_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';

abstract class FriendDatasource {
  Future<void> addAllNonFriends({required String uid});
  Stream<List<FriendModel>> getAllNonFriends({required String uid});
  Future<void> sendFriendRequest(String senderUid, String personUid);
}

class FriendDatasourceImpl implements FriendDatasource {
  final FirebaseFirestore firebaseFirestore;
  final FirebaseFunctions firebaseFunctions;
  const FriendDatasourceImpl({
    required this.firebaseFirestore,
    required this.firebaseFunctions,
  });

  @override
  Future<void> addAllNonFriends({required String uid}) async {
    var allUsers = await firebaseFirestore.collection('users').get();
    List<String> allUIDs = [];

    for (var doc in allUsers.docs) {
      var data = doc.data();
      var userUid = data['uid']?.toString() ?? '';
      if (userUid != uid) {
        allUIDs.add(userUid);
      }
    }
    await firebaseFirestore.collection('users').doc(uid).set({
      'manage_friends': {'non_friends': allUIDs},
    }, SetOptions(merge: true));
  }

  @override
  Stream<List<FriendModel>> getAllNonFriends({required String uid}) {
    return firebaseFirestore.collection('users').doc(uid).snapshots().asyncMap((
      docSnap,
    ) async {
      var allData = docSnap.data() ?? {};
      List nonFriendUIDs = allData['manage_friends']?['non_friends'] ?? [];

      List<FriendModel> list = [];

      var futures = nonFriendUIDs.map((nfUid) {
        return firebaseFirestore.collection('users').doc(nfUid).get();
      }).toList();

      var userDocs = await Future.wait(futures);

      for (var snap in userDocs) {
        var data = snap.data();
        if (data != null) {
          list.add(FriendModel.fromFirebase(data));
        }
      }

      return list;
    });
  }

  @override
  Future<void> sendFriendRequest(String senderUid, String personUid) async {
    log('Current User UID:  $senderUid');

    var sendReq = firebaseFunctions.httpsCallable('sendFriendRequest');
    await sendReq.call({'toUserId': personUid});
    await firebaseFirestore.collection('users').doc(senderUid).update({
      'manage_friends.pending_friends': FieldValue.arrayUnion([personUid]),
    });
  }
}
