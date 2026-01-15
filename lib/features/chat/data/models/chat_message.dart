import 'package:chat_app/features/chat/domain/entity/chat_message_entity.dart';

class ChatMessageModel {
  final String? messageID;
  final String? senderID;
  final String? text;
  final String? imageUrl;
  final List<String>? seenBy;
  final String? createdAt;

  const ChatMessageModel({
    this.messageID,
    this.senderID,
    this.text,
    this.imageUrl,
    this.seenBy,
    this.createdAt,
  });

  factory ChatMessageModel.fromMap(Map<String, dynamic> map, String docID) {
    return ChatMessageModel(
      messageID: docID,
      senderID: map['senderID'] ?? '',
      text: map['text'] ?? '',
      imageUrl: map['imageUrl'],
      seenBy: List<String>.from(map['seenBy'] ?? []),
      createdAt: map['createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'senderID': senderID,
      'text': text,
      'imageUrl': imageUrl,
      'seenBy': seenBy,
      'createdAt': createdAt,
    };
  }

  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      createdAt: createdAt,
      imageUrl: imageUrl,
      messageID: messageID,
      seenBy: seenBy,
      senderID: senderID,
      text: text,
    );
  }
}
