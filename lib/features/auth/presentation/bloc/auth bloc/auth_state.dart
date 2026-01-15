import 'package:equatable/equatable.dart';

sealed class AuthState extends Equatable {
  const AuthState();
}

class InitialAuthState extends AuthState {
  const InitialAuthState();
  @override
  List<Object?> get props => [];
}

class LoadingAuthState extends AuthState {
  const LoadingAuthState();
  @override
  List<Object?> get props => [];
}

class LoadedAuthState extends AuthState {
  const LoadedAuthState();
  @override
  List<Object?> get props => [];
}

class LoadedLoggedAuthState extends AuthState {
  const LoadedLoggedAuthState();
  @override
  List<Object?> get props => [];
}

class LoadedSignupAuthState extends AuthState {
  const LoadedSignupAuthState();
  @override
  List<Object?> get props => [];
}

class LoadedForgotPasswordAuthState extends AuthState {
  const LoadedForgotPasswordAuthState();
  @override
  List<Object?> get props => [];
}

class LoadedLoggedSessionAuthState extends AuthState {
  final bool isLogged;
  const LoadedLoggedSessionAuthState({required this.isLogged});
  @override
  List<Object?> get props => [isLogged];
}

class ErrorAuthState extends AuthState {
  final String error;
  const ErrorAuthState({required this.error});
  @override
  List<Object?> get props => [error];
}
