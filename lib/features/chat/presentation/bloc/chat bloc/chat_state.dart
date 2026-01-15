import 'package:chat_app/core/shared%20domain/entity/user_entity.dart';
import 'package:equatable/equatable.dart';

sealed class ChatState extends Equatable {
  const ChatState();
}

class LoadingChatState extends ChatState {
  const LoadingChatState();
  @override
  List<Object?> get props => [];
}

class LoadingSearchInChatState extends ChatState {
  const LoadingSearchInChatState();
  @override
  List<Object?> get props => [];
}

class InitialChatState extends ChatState {
  const InitialChatState();
  @override
  List<Object?> get props => [];
}

class LoadedChatState extends ChatState {
  final UserEntity userEntity;
  const LoadedChatState({required this.userEntity});
  LoadedChatState copyWith({UserEntity? userEntity}) {
    return LoadedChatState(userEntity: userEntity ?? this.userEntity);
  }

  @override
  List<Object?> get props => [userEntity];
}

class LoadedSearchState extends ChatState {
  final List<UserEntity> allUsers;
  const LoadedSearchState({required this.allUsers});

  @override
  List<Object?> get props => [allUsers];
}

class ErrorChatState extends ChatState {
  final String error;
  const ErrorChatState({required this.error});
  @override
  List<Object?> get props => [error];
}
// ----Sign out portion

class LoadingSignoutChatState extends ChatState {
  const LoadingSignoutChatState();
  @override
  List<Object?> get props => [];
}

class LoadedSignOutChatState extends ChatState {
  const LoadedSignOutChatState();
  @override
  List<Object?> get props => [];
}

class ErrorSignoutChatState extends ChatState {
  final String error;
  const ErrorSignoutChatState({required this.error});
  @override
  List<Object?> get props => [error];
}
