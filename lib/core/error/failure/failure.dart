abstract class Failure {
  final String message;
  const Failure({required this.message});
}

class AuthFailure extends Failure {
  AuthFailure({required super.message});
}

class NetworkFailure extends Failure {
  NetworkFailure({required super.message});
}

class FirebaseFailure extends Failure {
  FirebaseFailure({required super.message});
}

class UnknownFailure extends Failure {
  UnknownFailure({required super.message});
}
