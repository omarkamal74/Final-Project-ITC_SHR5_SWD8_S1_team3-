import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String id;
  final String text;
  final DateTime createdAt;
  final bool read;
  final String? requestId;

  NotificationModel({
    required this.id,
    required this.text,
    required this.createdAt,
    this.read = false,
    this.requestId,
  });

  static NotificationModel fromMap(Map<String, dynamic> map, String id) {
    return NotificationModel(
      id: id,
      text: (map['text'] ?? '') as String,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      read: (map['read'] ?? false) as bool,
      requestId: map['requestId'] as String?,
    );
  }
}
