import 'dart:async';

import 'package:chat_app/core/error/failure/failure.dart';
import 'package:chat_app/core/shared%20domain/usercases/get_user_uid_usercase.dart';
import 'package:chat_app/core/shared%20domain/usercases/signout_usecase.dart';
import 'package:chat_app/features/chat/domain/usecases/get_all_users_usercase.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_event.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_state.dart';
import 'package:chat_app/features/user%20profile/domain/usecases/get_user_usercase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final GetUserUsercase getUserUsercase;
  final GetUserUidUsecase getUserUidUsecase;
  final SignoutUsecase signoutUsecase;
  final GetAllUsersUsercase getAllUsersUsercase;
  ChatBloc({
    required this.getUserUsercase,
    required this.getAllUsersUsercase,
    required this.getUserUidUsecase,
    required this.signoutUsecase,
  }) : super(InitialChatState()) {
    on<GetUserDataEvent>(getUserDataEvent);
    on<SignOutEvent>(signoutEvent);
    on<GetAllUsersInChatEvent>(onGetAllUsersInChatEvent);
  }

  Future<void> getUserDataEvent(
    GetUserDataEvent event,
    Emitter<ChatState> emit,
  ) async {
    try {
      print('Start');
      emit(LoadingChatState());
      var uid = await getUserUidUsecase();
      var userEntity = await getUserUsercase(uid: uid);
      print('mid');
      emit(LoadedChatState(userEntity: userEntity));
      print('End');
    } on Failure catch (e) {
      emit(ErrorChatState(error: e.message));
    }
  }

  Future<void> signoutEvent(SignOutEvent event, Emitter<ChatState> emit) async {
    try {
      emit(LoadingSignoutChatState());
      await signoutUsecase();
      emit(LoadedSignOutChatState());
    } on Failure catch (e) {
      emit(ErrorSignoutChatState(error: e.message));
    }
  }

  Future<void> onGetAllUsersInChatEvent(
    GetAllUsersInChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    try {
      emit(LoadingSearchInChatState());
      var uid = await getUserUidUsecase();
      var data = await getAllUsersUsercase(uid, event.searchKeyword);
      emit(LoadedSearchState(allUsers: data));
    } on Failure catch (e) {
      emit(ErrorChatState(error: e.message));
    }
  }
}
