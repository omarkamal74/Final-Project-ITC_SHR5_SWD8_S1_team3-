import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

enum ReviewResult { pending, accepted, rejected }

class TechReview {
  final ReviewResult result;
  final String rejectionReason;
  final DateTime? submittedAt;

  TechReview({
    required this.result,
    this.rejectionReason = '',
    this.submittedAt,
  });
}

Duration reviewWaitTime = Duration(minutes: 1);

Future<TechReview> fetchTechReview() async {
  try {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return TechReview(result: ReviewResult.pending);
    }

    DocumentSnapshot<Map<String, dynamic>> doc = await FirebaseFirestore
        .instance
        .collection('technicians')
        .doc(user.uid)
        .get();

    Map<String, dynamic>? data = doc.data();
    if (data == null) {
      return TechReview(result: ReviewResult.pending);
    }

    String status = (data['status'] ?? 'pending')
        .toString()
        .trim()
        .toLowerCase();

    debugPrint('Technician UID: ${user.uid}');
    debugPrint('Technician status: $status');
    ReviewResult result = ReviewResult.pending;
    if (status == 'accepted') {
      result = ReviewResult.accepted;
    } else if (status == 'rejected') {
      result = ReviewResult.rejected;
    }

    Timestamp? submitted = data['submittedAt'] as Timestamp?;

    return TechReview(
      result: result,
      rejectionReason: (data['rejectionReason'] ?? '').toString(),
      submittedAt: submitted?.toDate(),
    );
  } catch (e) {
    debugPrint('fetchTechReview error: $e');
    return TechReview(result: ReviewResult.pending);
  }
}

Future<void> signOutTech() async {
  try {
    await FirebaseAuth.instance.signOut();
  } catch (_) {}
}
