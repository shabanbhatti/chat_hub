class ChatRoomEntity {
  final String? roomID;
  final List<String>? participants;
  final String? lastMessage;
  final String? lastMessageSender;
  final String? lastMessageTime;
  final String? createdAt;
  final String? updatedAt;

  const ChatRoomEntity({
    this.roomID,
    this.participants,
    this.lastMessage,
    this.lastMessageSender,
    this.lastMessageTime,
    this.createdAt,
    this.updatedAt,
  });
}
