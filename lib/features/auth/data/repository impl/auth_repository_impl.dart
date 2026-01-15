import 'dart:developer';
import 'dart:io';

import 'package:chat_app/core/error/failure/failure.dart';
import 'package:chat_app/core/error/firebase%20exceptions/auth_exceptions.dart';
import 'package:chat_app/features/auth/data/remote%20datasource/auth_datasource.dart';
import 'package:chat_app/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDatasource authDatasource;

  const AuthRepositoryImpl({required this.authDatasource});

  @override
  Future<String> login({
    required String email,
    required String password,
  }) async {
    try {
      return await authDatasource.login(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      print('1');
      log(e.code);
      var exception = handleFirebaseAuthExceptions(e.code);
      throw AuthFailure(message: exception);
    } on SocketException {
      print('2');
      throw NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<String> signup({
    required String email,
    required String password,
  }) async {
    try {
      return await authDatasource.signup(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      log(e.code);
      var exception = handleFirebaseAuthExceptions(e.code);
      throw AuthFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    try {
      await authDatasource.forgotPassword(email: email);
    } on FirebaseAuthException catch (e) {
      log(e.code);
      var exception = handleFirebaseAuthExceptions(e.code);
      throw AuthFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<bool> loggedSession() async {
    try {
      return await authDatasource.loggedSession();
    } on FirebaseAuthException catch (e) {
      log(e.code);
      var exception = handleFirebaseAuthExceptions(e.code);
      throw AuthFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await authDatasource.signOut();
    } on FirebaseAuthException catch (e) {
      log(e.code);
      var exception = handleFirebaseAuthExceptions(e.code);
      throw AuthFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }

  @override
  Future<String> getUserUid() async {
    try {
      return await authDatasource.getUserUid();
    } on FirebaseAuthException catch (e) {
      log(e.code);
      var exception = handleFirebaseAuthExceptions(e.code);
      throw AuthFailure(message: exception);
    } on SocketException {
      throw NetworkFailure(message: 'No internet connection');
    }
  }
}
