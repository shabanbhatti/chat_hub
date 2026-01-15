class ChatMessageEntity {
  final String? messageID;
  final String? senderID;
  final String? text;
  final String? imageUrl;
  final List<String>? seenBy;
  final String? createdAt;

  const ChatMessageEntity({
    this.messageID,
    this.senderID,
     this.text,
    this.imageUrl,
     this.seenBy,
     this.createdAt,
  });

 
}