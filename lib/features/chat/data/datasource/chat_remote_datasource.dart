import 'package:chat_app/features/user%20profile/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class ChatRemoteDatasource {
  Future<List<UserModel>> getAllUsers(
    String currentUserUid,
    String searchKeyword,
  );
}

class ChatRemoteDatasourceImpl implements ChatRemoteDatasource {
  final FirebaseFirestore firebaseFirestore;
  const ChatRemoteDatasourceImpl({required this.firebaseFirestore});
  @override
  Future<List<UserModel>> getAllUsers(
    String currentUserUid,
    String searchKeyword,
  ) async {
    var getCol = await firebaseFirestore.collection('users').get();
    var data = getCol.docs;
    print(data.length);
    List<UserModel> list = [];
    for (var index in data) {
      print(index.data());
      if (index.data()['uid'] != currentUserUid) {
        list.add(UserModel.fromFirebase(index.data()));
      }
    }
    print(list);
    if (searchKeyword.isEmpty || searchKeyword == '') {
      return [];
    } else {
      return list
          .where(
            (element) => element.name!.toLowerCase().contains(
              searchKeyword.toLowerCase().trim(),
            ),
            // ||
            // element.username!.toLowerCase().contains(
            //   searchKeyword.toLowerCase().trim(),
            // ),
          )
          .toList();
    }
  }
}
