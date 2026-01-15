import 'dart:io';

import 'package:chat_app/core/error/failure/failure.dart';
import 'package:chat_app/core/error/firebase%20exceptions/firebase_exception.dart';
import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:chat_app/features/user%20profile/data/datasource/user_datasource.dart';
import 'package:chat_app/features/user%20profile/data/models/user_model.dart';
import 'package:chat_app/features/user%20profile/domain/repository/user_repository.dart';
import 'package:firebase_core/firebase_core.dart';

class UserRepositoryImpl implements UserRepository {
  final UserDatasource userDatasource;
  const UserRepositoryImpl({required this.userDatasource});

  @override
  Future<void> insertUser(UserEntity userEntity) async {
    try {
      await userDatasource.insertUser(
        UserModel(
          createdAt: userEntity.createdAt,
          email: userEntity.email,
          name: userEntity.name,
          phoneNumber: userEntity.phoneNumber,
          uid: userEntity.uid,
          username: userEntity.username,
        ),
      );
    } on FirebaseException catch (e) {
      var exception = handleFirebaseException(e.code);
      throw FirebaseFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<UserEntity> getUser(String uid) async {
    try {
      var data = await userDatasource.getUser(uid: uid);
      return data.toEntity();
    } on FirebaseException catch (e) {
      var exception = handleFirebaseException(e.code);
      throw FirebaseFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }
  
  @override
  Future<List<UserEntity>> getAllUser()async{
    try {
      var data = await userDatasource.getAllUsers();
      return data.map((e) => e.toEntity(),).toList();
    } on FirebaseException catch (e) {
      var exception = handleFirebaseException(e.code);
      throw FirebaseFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }
}
