import 'dart:async';
import 'package:final_project/screens/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:final_project/theme/app_colors.dart';
import 'package:final_project/screens/technician/requests/technican_requstes.dart';
import 'package:final_project/screens/technician/shared/tech_review_service.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart';
import 'package:final_project/screens/technician/register/t05_rejected_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:final_project/screens/technician/register/t08_notifications_permission.dart';

class TechPendingScreen extends StatefulWidget {
  @override
  State<TechPendingScreen> createState() => _TechPendingScreenState();
}

class _TechPendingScreenState extends State<TechPendingScreen> {
  Timer? timer;

  @override
  void initState() {
    super.initState();
    checkResult();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
  Future<void> _askNotificationsOnce() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final ref = FirebaseFirestore.instance.collection('technicians').doc(uid);
    final snap = await ref.get();
    if (snap.data()?['notifAsked'] == true) return;
    if (!mounted) return;
    await showNotificationPermissionDialog(context);
    await ref.update({'notifAsked': true});
  }

  Future<void> checkResult() async {
    TechReview review = await fetchTechReview();
    if (!mounted) return;

    if (review.result == ReviewResult.accepted) {
      await _askNotificationsOnce();
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => TechnicanRequstes()),
            (route) => route.isFirst,
      );
    } else if (review.result == ReviewResult.rejected) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => TechRejectedScreen(reason: review.rejectionReason),
        ),
      );
    } else {
            Duration wait = Duration(minutes: 10);
      DateTime? submitted = review.submittedAt;
      if (submitted != null) {
        Duration left = reviewWaitTime - DateTime.now().difference(submitted);
        if (left > Duration.zero) {
          wait = left;
        }
      }
      timer = Timer(wait, checkResult);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f9f9),
      body: SafeArea(
        child: TechStatusView(
          icon: Icons.access_time,
          color: AppColors.warning,
          title: 'طلبك قيد المراجعة',
          message:
          'استلمنا بياناتك وهنراجعها خلال 24 ساعة. هنبلغك على الموبايل والبريد أول ما يتم القبول، وبعدها هتقدر تسجل دخول بالبريد وكلمة السر اللي اخترتهم.',
          buttons: [
            TechButton(
              text: 'تواصل مع الدعم',
              style: TechButtonStyle.outline,
              onPressed: () => comingSoon(context),
            ),
            TechButton(
              text: 'تسجيل الخروج',
              style: TechButtonStyle.danger,
              onPressed: () async {
                await signOutTech();
                if (!context.mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => Login()),
                      (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
