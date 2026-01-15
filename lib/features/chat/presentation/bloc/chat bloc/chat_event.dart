import 'package:equatable/equatable.dart';

sealed class ChatEvent extends Equatable {
  const ChatEvent();
  @override
  List<Object?> get props => [];
}

class GetUserDataEvent extends ChatEvent {
  const GetUserDataEvent();
}

class SignOutEvent extends ChatEvent {
  const SignOutEvent();
}

class GetAllUsersInChatEvent extends ChatEvent {
  final String searchKeyword;
  const GetAllUsersInChatEvent({required this.searchKeyword});
  @override
  List<Object?> get props => [searchKeyword];
}
