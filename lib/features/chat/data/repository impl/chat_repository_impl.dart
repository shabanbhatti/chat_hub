import 'package:chat_app/core/error/failure/failure.dart';
import 'package:chat_app/core/error/firebase%20exceptions/firebase_exception.dart';
import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:chat_app/features/chat/data/datasource/chat_remote_datasource.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDatasource chatRemoteDatasource;
  const ChatRepositoryImpl({required this.chatRemoteDatasource});
  @override
  Future<List<UserEntity>> getAllUsers(
    String currentUserUid,
    String searchKeyword,
  ) async {
    try {
      var data = await chatRemoteDatasource.getAllUsers(
        currentUserUid,
        searchKeyword,
      );
      return data.map((e) => e.toEntity()).toList();
    } on FirebaseException catch (e) {
      var message = handleFirebaseException(e.code);
      throw FirebaseFailure(message: message);
    }
  }
}
