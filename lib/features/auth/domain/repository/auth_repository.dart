abstract class AuthRepository {
  Future<String> login({required String email, required String password});
  Future<String> signup({required String email, required String password});
  Future<void> forgotPassword({required String email});
  Future<bool> loggedSession();
  Future<void> signOut();
  Future<String> getUserUid();
}
