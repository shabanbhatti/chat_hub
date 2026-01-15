import 'package:chat_app/features/user%20profile/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class UserDatasource {
  Future<void> insertUser(UserModel userModel);
  Future<UserModel> getUser({required String uid});
  Future<List<UserModel>> getAllUsers();
}

class UserDatasourceImpl implements UserDatasource {
  final FirebaseFirestore firebaseFirestore;
  const UserDatasourceImpl({required this.firebaseFirestore});

  @override
  Future<void> insertUser(UserModel userModel) async {
    await firebaseFirestore
        .collection('users')
        .doc(userModel.uid)
        .set(userModel.toFirebase());
  }

  @override
  Future<UserModel> getUser({required String uid}) async {
    var getDoc = await firebaseFirestore.collection('users').doc(uid).get();

    var data = getDoc.data() ?? {};
    return UserModel.fromFirebase(data);
  }
  
  @override
  Future<List<UserModel>> getAllUsers()async{
    var getDoc = await firebaseFirestore.collection('users').get();
    var data= getDoc.docs;
    
    return data.map((e) => UserModel.fromFirebase(e.data()),).toList();
  }
}
