import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String id;
  final int requestNumber;
  final String otherName;
  final String lastMessage;
  final DateTime? lastMessageAt;

  ChatModel({
    required this.id,
    required this.requestNumber,
    required this.otherName,
    required this.lastMessage,
    this.lastMessageAt,
  });

  static ChatModel fromMap(
    Map<String, dynamic> map,
    String id, {
    required bool isTechnician,
  }) {
    return ChatModel(
      id: id,
      requestNumber: (map['requestNumber'] ?? 0) as int,
      otherName:
          (map[isTechnician ? 'clientName' : 'technicianName'] ?? '') as String,
      lastMessage: (map['lastMessage'] ?? '') as String,
      lastMessageAt: (map['lastMessageAt'] as Timestamp?)?.toDate(),
    );
  }
}
