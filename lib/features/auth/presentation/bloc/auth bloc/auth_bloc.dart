import 'dart:async';

import 'package:chat_app/core/error/failure/failure.dart';
import 'package:chat_app/features/auth/domain/usercases/forgot_password_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/logged_session_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/login_usecase.dart';
import 'package:chat_app/features/auth/domain/usercases/signup_usecase.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth%20bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;
  final SignupUsecase signupUsecase;
  final ForgotPasswordUsecase forgotPasswordUsecase;
  final LoggedSessionUsecase loggedSessionUsecase;

  AuthBloc({
    required this.loginUsecase,
    required this.signupUsecase,
    required this.forgotPasswordUsecase,
    required this.loggedSessionUsecase,
  }) : super(InitialAuthState()) {
    on<LoginAuthEvent>(onLoginEvent);
    on<SignupAuthEvent>(onSignupEvent);
    // on<LogOutEvent>(logOutEvent);
    on<ForgotPasswordAuthEvent>(onForgotPasswordEvent);
    on<LoggedSessionEvent>(loggedSessionEvent);
  }

  Future<void> onLoginEvent(
    LoginAuthEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(LoadingAuthState());
      await loginUsecase(email: event.email, password: event.password);

      emit(LoadedAuthState());
      emit(LoadedLoggedAuthState());
    } on AuthFailure catch (e) {
      emit(ErrorAuthState(error: e.message));
    }
  }

  Future<void> onSignupEvent(
    SignupAuthEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(LoadingAuthState());
      await signupUsecase(
        userEntity: event.userEntity,
        password: event.password,
      );

      emit(LoadedAuthState());
      emit(LoadedSignupAuthState());
    } on Failure catch (e) {
      emit(ErrorAuthState(error: e.message));
    }
  }

  Future<void> onForgotPasswordEvent(
    ForgotPasswordAuthEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(LoadingAuthState());
      await forgotPasswordUsecase(email: event.email);
      emit(LoadedAuthState());
      emit(LoadedForgotPasswordAuthState());
    } on Failure catch (e) {
      emit(ErrorAuthState(error: e.message));
    }
  }

  Future<void> loggedSessionEvent(
    LoggedSessionEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(LoadingAuthState());
      var isLogged = await loggedSessionUsecase();
      emit(LoadedLoggedSessionAuthState(isLogged: isLogged));
    } on Failure catch (e) {
      emit(ErrorAuthState(error: e.message));
    }
  }

  // Future<void> logOutEvent(LogOutEvent event, Emitter<AuthState> emit) async {
  //   try {
  //     emit(LoadingAuthState());
  //     await signoutUsecase();
  //     emit(LoadedAuthState());
  //   } on Failure catch (e) {
  //     emit(ErrorAuthState(error: e.message));
  //   }
  // }
}
