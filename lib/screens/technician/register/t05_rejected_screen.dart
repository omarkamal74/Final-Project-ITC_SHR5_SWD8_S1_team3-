import 'package:final_project/screens/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:final_project/theme/app_colors.dart';
import 'package:final_project/screens/technician/shared/tech_models.dart';
import 'package:final_project/screens/technician/shared/tech_review_service.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart';
import 'package:final_project/screens/technician/register/technican_register.dart';

class TechRejectedScreen extends StatelessWidget {
  final TechRegisterData? data;
  final String reason;

  TechRejectedScreen({this.data, this.reason = ''});

  @override
  Widget build(BuildContext context) {
    String shownReason = reason.isEmpty
        ? 'مفيش سبب مكتوب. تقدر تعدّل بياناتك وتقدّم تاني.'
        : reason;

    return Scaffold(
      backgroundColor: Color(0xfff6f9f9),
      body: SafeArea(
        child: TechStatusView(
          icon: Icons.error_outline,
          color: AppColors.danger,
          title: 'تم رفض طلبك',
          message: 'للأسف مقدرناش نقبل حسابك دلوقتي. بس تقدر تعدّل بياناتك وتقدّم تاني.',
          extra: TechCard(
            borderColor: AppColors.danger.withValues(alpha: 0.4),
            fillColor: Color(0xFFFDECEA),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'سبب الرفض',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.danger,
                  ),
                ),
                SizedBox(height: 8),
                Text(shownReason),
              ],
            ),
          ),
          buttons: [
            TechButton(
              text: 'تعديل البيانات وإعادة التقديم',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TechnicanRegister()),
                );
              },
            ),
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
