import 'package:chat_app/features/chat/domain/entity/chat_room_entity.dart';

class ChatRoomModel {
  final String? roomID;
  final List<String>? participants;
  final String? lastMessage;
  final String? lastMessageSender;
  final String? lastMessageTime;
  final String? createdAt;
  final String? updatedAt;

  const ChatRoomModel({
    this.roomID,
    this.participants,
    this.lastMessage,
    this.lastMessageSender,
    this.lastMessageTime,
    this.createdAt,
    this.updatedAt,
  });

  factory ChatRoomModel.fromMap(Map<String, dynamic> map) {
    return ChatRoomModel(
      roomID: map['roomID'] as String,
      participants: List<String>.from(map['participants'] ?? []),
      lastMessage: map['lastMessage'] ?? '',
      lastMessageSender: map['lastMessageSender'] ?? '',
      lastMessageTime: map['lastMessageTime'] ?? '',
      createdAt: map['createdAt'] ?? '',
      updatedAt: map['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'roomID': roomID,
      'participants': participants,
      'lastMessage': lastMessage,
      'lastMessageSender': lastMessageSender,
      'lastMessageTime': lastMessageTime,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  ChatRoomEntity toEntity() {
    return ChatRoomEntity(
      createdAt: createdAt,
      lastMessage: lastMessage,
      lastMessageSender: lastMessageSender,
      lastMessageTime: lastMessageTime,
      participants: participants,
      roomID: roomID,
      updatedAt: updatedAt,
    );
  }
}
