import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthDatasource {
  Future<String> login({required String email, required String password});
  Future<String> signup({required String email, required String password});
  Future<void> forgotPassword({required String email});
  Future<bool> loggedSession();
  Future<String> getUserUid();
  Future<void> signOut();
}

class AuthDatasourceImpl implements AuthDatasource {
  final FirebaseAuth firebaseAuth;
  const AuthDatasourceImpl({required this.firebaseAuth});

  @override
  Future<String> login({
    required String email,
    required String password,
  }) async {
    var user = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (!user.user!.emailVerified) {
      await firebaseAuth.signOut();
      throw FirebaseAuthException(
        code: 'email-not-verified',
        message: 'Email is not verified',
      );
    }
    return user.user!.uid;
  }

  @override
  Future<String> signup({
    required String email,
    required String password,
  }) async {
    var user = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await user.user?.sendEmailVerification();

    return user.user!.uid;
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<bool> loggedSession() async {
    var user = firebaseAuth.currentUser;
    if (user == null) {
      return false;
    } else {
      return true;
    }
  }

  @override
  Future<String> getUserUid() async {
    var uid = firebaseAuth.currentUser?.uid;
    return uid ?? '';
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
  }
}
