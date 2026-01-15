import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();
}

class LoginAuthEvent extends AuthEvent {
  final String email;
  final String password;
  const LoginAuthEvent({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];
}

class SignupAuthEvent extends AuthEvent {
  final UserEntity userEntity;
  final String password;
  const SignupAuthEvent({required this.userEntity, required this.password});
  @override
  List<Object?> get props => [userEntity, password];
}

class LoggedSessionEvent extends AuthEvent {
  const LoggedSessionEvent();
  @override
  List<Object?> get props => [];
}

// class LogOutEvent extends AuthEvent {
//   const LogOutEvent();
//   @override
//   List<Object?> get props => [];
// }

class ForgotPasswordAuthEvent extends AuthEvent {
  final String email;
  const ForgotPasswordAuthEvent({required this.email});
  @override
  List<Object?> get props => [email];
}
