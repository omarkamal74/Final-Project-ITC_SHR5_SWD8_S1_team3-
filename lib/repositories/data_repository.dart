import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/models/chat_model.dart';
import 'package:final_project/models/notification_model.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class DataRepository {
  static const String requestsCollection = 'Requests';

  static String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  static Stream<List<ServiceRequestModel>> _requestsBy(String field) {
    final uid = _uid;
    if (uid == null) return Stream.value(<ServiceRequestModel>[]);

    return FirebaseFirestore.instance
        .collection(requestsCollection)
        .where(field, isEqualTo: uid)
        .snapshots()
        .map((snap) {
          final list = <ServiceRequestModel>[];
          for (final d in snap.docs) {
            try {
              list.add(ServiceRequestModel.fromMap(d.data(), d.id));
            } catch (e) {
              debugPrint('Skipped bad request ${d.id}: $e');
            }
          }
          list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return list;
        });
  }

  static Stream<List<ServiceRequestModel>> clientRequests() =>
      _requestsBy('client_id');

  static Stream<List<ServiceRequestModel>> technicianRequests() =>
      _requestsBy('technician_id');

  static Stream<List<ChatModel>> chats({required bool isTechnician}) {
    final uid = _uid;
    if (uid == null) return Stream.value(<ChatModel>[]);

    return FirebaseFirestore.instance
        .collection('chats')
        .where(isTechnician ? 'technician_id' : 'client_id', isEqualTo: uid)
        .snapshots()
        .map((snap) {
          final list = snap.docs
              .map(
                (d) => ChatModel.fromMap(
                  d.data(),
                  d.id,
                  isTechnician: isTechnician,
                ),
              )
              .toList();
          list.sort(
            (a, b) => (b.lastMessageAt ?? DateTime(2000)).compareTo(
              a.lastMessageAt ?? DateTime(2000),
            ),
          );
          return list;
        });
  }

  static Stream<List<NotificationModel>> notifications({
    required bool isTechnician,
  }) {
    final uid = _uid;
    if (uid == null) return Stream.value(<NotificationModel>[]);

    return FirebaseFirestore.instance
        .collection(isTechnician ? 'technicians' : 'users')
        .doc(uid)
        .collection('notifications')
        .snapshots()
        .map((snap) {
          final list = snap.docs
              .map((d) => NotificationModel.fromMap(d.data(), d.id))
              .toList();
          list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return list;
        });
  }
}
