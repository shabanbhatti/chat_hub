import 'dart:async';
import 'dart:developer';

import 'package:chat_app/core/error/failure/failure.dart';
import 'package:chat_app/core/shared%20domain/usercases/get_user_uid_usercase.dart';
import 'package:chat_app/features/friends/domain/entity/friend_entity.dart';
import 'package:chat_app/features/friends/domain/usecases/add_all_non_friends_usecase.dart';
import 'package:chat_app/features/friends/domain/usecases/get_all_non_friends_usecase.dart';
import 'package:chat_app/features/friends/domain/usecases/send_request_usecase.dart';
import 'package:chat_app/features/friends/presentation/bloc/friend%20bloc/friends_event.dart';
import 'package:chat_app/features/friends/presentation/bloc/friend%20bloc/friends_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FriendsBloc extends Bloc<FriendsEvent, FriendsState> {
  GetUserUidUsecase getUserUidUsecase;
  AddAllNonFriendsUsecase addAllNonFriendsUsecase;
  GetAllNonFriendsUsecase getAllNonFriendsUsecase;

  SendRequestUsecase sendRequestUsecase;
  StreamSubscription? streamSubscription;
  FriendsBloc({
    required this.addAllNonFriendsUsecase,
    required this.sendRequestUsecase,
    required this.getUserUidUsecase,
    required this.getAllNonFriendsUsecase,
  }) : super(InitialFriendsState()) {
    on<AddAllNonFriends>(addAllNonFriends);
    on<GetAllNonFriendEvent>(getAllNonFriends);
    on<SendRequestEvent>(onSendRequestEvent);
    on<StartListeningNonFriendsEvent>(startListeningNonFriendsEvent);
  }

  Future<void> addAllNonFriends(
    AddAllNonFriends event,
    Emitter<FriendsState> emit,
  ) async {
    try {
      emit(LoadingFriendsState());
      var uid = await getUserUidUsecase();
      log(uid);
      await addAllNonFriendsUsecase(uid: uid);
      // emit(LoadedFriendsState(friendsList: data));
    } on Failure catch (e) {
      emit(ErrorFriendsState(error: e.message));
    } catch (e) {
      emit(ErrorFriendsState(error: e.toString()));
    }
  }

  FutureOr<void> startListeningNonFriendsEvent(
    StartListeningNonFriendsEvent event,
    Emitter<FriendsState> emit,
  ) async {
    await streamSubscription?.cancel();
    emit(LoadingFriendsState());

    try {
      final uid = await getUserUidUsecase();
      log('Starting real-time non-friends stream for UID: $uid');

      final stream = getAllNonFriendsUsecase(uid);

      streamSubscription = stream.listen(
        (List<FriendEntity> nonFriends) {
          // Har update pe internal event bhejo
          add(GetAllNonFriendEvent(friendsList: nonFriends));
        },
        onError: (error) {
          emit(ErrorFriendsState(error: error.toString()));
        },
      );
    } on Failure catch (e) {
      emit(ErrorFriendsState(error: e.message));
    } catch (e) {
      emit(ErrorFriendsState(error: e.toString()));
    }
  }

  Future<void> getAllNonFriends(
    GetAllNonFriendEvent event,
    Emitter<FriendsState> emit,
  ) async {
    if (isClosed) return;
    try {
      if (event.friendsList.isEmpty) {
        emit(InitialFriendsState());
      } else {
        emit(LoadedFriendsState(friendsList: event.friendsList));
      }
    } on Failure catch (e) {
      emit(ErrorFriendsState(error: e.message));
    } catch (e) {
      emit(ErrorFriendsState(error: e.toString()));
    }
  }

  @override
  Future<void> close() {
    streamSubscription?.cancel();
    return super.close();
  }

  Future<void> onSendRequestEvent(
    SendRequestEvent event,
    Emitter<FriendsState> emit,
  ) async {
    try {
      emit(LoadingFriendsState());
      var uid = await getUserUidUsecase();
      await sendRequestUsecase(uid, event.uid);
      add(StartListeningNonFriendsEvent());
    } on Failure catch (e) {
      emit(ErrorFriendsState(error: e.message));
    } catch (e) {
      emit(ErrorFriendsState(error: e.toString()));
    }
  }
}
