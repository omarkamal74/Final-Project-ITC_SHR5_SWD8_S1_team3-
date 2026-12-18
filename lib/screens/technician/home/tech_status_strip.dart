import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:final_project/theme/app_colors.dart';

class TechStatusStrip extends StatelessWidget {
  final int completedCount;
  final num? earnings;

  const TechStatusStrip({
    super.key,
    required this.completedCount,
    this.earnings,
  });

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final techRef = FirebaseFirestore.instance
        .collection('technicians')
        .doc(uid);

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: techRef.snapshots(),
      builder: (context, snap) {
        final d = snap.data?.data() ?? {};
        final available = d['available'] == true;
        final sum = (d['ratingSum'] ?? 0) as num;
        final count = (d['ratingCount'] ?? 0) as num;
        final rating = count == 0 ? '-' : (sum / count).toStringAsFixed(1);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Switch(
                    value: available,
                    activeColor: AppColors.primary,
                    onChanged: uid.isEmpty
                        ? null
                        : (v) => techRef.update({'available': v}),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'متاح لاستقبال طلبات',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                      Text(
                        available
                            ? 'العملاء يشوفوك في القوايم'
                            : 'مش هتظهر للعملاء دلوقتي',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSoft,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                if (earnings != null) ...[
                  _stat(
                    '${earnings! % 1 == 0 ? earnings!.toInt() : earnings} ج',
                    'إجمالي الأرباح',
                  ),
                  const SizedBox(width: 8),
                ],
                _stat('$completedCount', 'طلبات مكتملة'),
                const SizedBox(width: 8),
                _stat(rating, 'تقييمك'),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: AppColors.textSoft),
            ),
          ],
        ),
      ),
    );
  }
}
