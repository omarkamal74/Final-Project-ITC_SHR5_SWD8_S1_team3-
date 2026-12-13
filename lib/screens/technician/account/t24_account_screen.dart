import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart'
    show TechBottomNav;
import 'package:final_project/screens/auth/start_page.dart';
import 'package:final_project/screens/technician/messages/technican_messages.dart';
import 'package:final_project/screens/technician/requests/technican_requstes.dart';
import 'package:final_project/theme/app_colors.dart';
import 'package:final_project/screens/technician/account/t02_terms_screen.dart';
import 'package:final_project/screens/technician/account/t26_support_sheet.dart';
import 'package:final_project/screens/technician/account/t25_edit_data_screen.dart';

// شاشة حسابي للفني (T24)
class TechAccountScreen extends StatelessWidget {
  const TechAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        bottomNavigationBar: TechBottomNav(
          index: 2,
          onTap: (i) {
            if (i == 0) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => TechnicanRequstes()),
              );
            } else if (i == 1) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => TechnicanMessages()),
              );
            }
          },
        ),
        body: SafeArea(
          child: uid == null
              ? const Center(child: Text('سجّل دخولك الأول'))
              : StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance
                .collection('technicians')
                .doc(uid)
                .snapshots(),
            builder: (context, snap) {
              if (snap.hasError) {
                return const Center(
                  child: Text('حصل خطأ في تحميل البيانات'),
                );
              }
              if (!snap.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final data = snap.data!.data() ?? {};
              return _TechAccountBody(uid: uid, data: data);
            },
          ),
        ),
      ),
    );
  }
}

class _TechAccountBody extends StatefulWidget {
  final String uid;
  final Map<String, dynamic> data;

  const _TechAccountBody({required this.uid, required this.data});

  @override
  State<_TechAccountBody> createState() => _TechAccountBodyState();
}

class _TechAccountBodyState extends State<_TechAccountBody> {
  late final Future<_Stats> _statsFuture;

  @override
  void initState() {
    super.initState();
    _statsFuture = _loadStats();
  }

  // عدد الطلبات المكتملة والتقييمات المكتوبة من collection Requests
  Future<_Stats> _loadStats() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('Requests')
          .where('technician_id', isEqualTo: widget.uid)
          .get();

      final completed = snap.docs.where((d) {
        final s = d.data()['status'];
        return s == 'completed' || s == 'rated';
      }).length;

      final reviews = snap.docs
          .map((d) => d.data())
          .where((r) =>
      r['status'] == 'rated' &&
          (r['review'] ?? '').toString().trim().isNotEmpty)
          .toList();

      return _Stats(completed, reviews);
    } catch (_) {
      return _Stats(0, []);
    }
  }

  Future<void> _setAvailable(bool value) async {
    try {
      await FirebaseFirestore.instance
          .collection('technicians')
          .doc(widget.uid)
          .update({'available': value});
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ما اتحفظش التغيير، جرّب تاني')),
      );
    }
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => StartPage()),
          (route) => false,
    );
  }

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('الشاشة دي هنوصلها في الخطوة اللي بعدها')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.data;

    final name = (d['name'] ?? '') as String;
    final email = (d['email'] ?? '') as String;
    final phone = (d['phone'] ?? '') as String;
    final status = (d['status'] ?? 'pending') as String;
    final available = (d['available'] ?? false) as bool;
    final years = (d['yearsOfExperience'] ?? 0) as num;
    final ratingSum = (d['ratingSum'] ?? 0) as num;
    final ratingCount = (d['ratingCount'] ?? 0) as num;
    final spec = (d['specialization'] ?? '') as String;
    final otherSpec = (d['otherSpecialization'] ?? '') as String;
    final paymentType = (d['paymentType'] ?? '') as String;
    final hourly = d['hourlyPrice'];
    final governorate = (d['governorate'] ?? '') as String;
    final cities = (d['cities'] as List?)?.join('، ') ?? '';
    final bio = (d['workDescription'] ?? '') as String;

    final verified = status == 'accepted';
    final avg = ratingCount > 0 ? ratingSum / ratingCount : 0.0;
    final specText = spec == 'خدمات اخرى'
        ? (otherSpec.isEmpty ? 'خدمات أخرى' : otherSpec)
        : spec;
    final priceText = (paymentType == 'بالساعة' && hourly != null)
        ? '$hourly جنيه / ساعة'
        : 'بالاتفاق';
    final initial = name.isEmpty ? '؟' : name.substring(0, 1);

    return FutureBuilder<_Stats>(
      future: _statsFuture,
      builder: (context, snap) {
        final stats = snap.data ?? _Stats(0, []);

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'حسابي',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 12),

            // كارت الفني
            _card(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      initial,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),
                        Text(
                          email,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSoft,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: (verified
                                ? AppColors.success
                                : AppColors.warning)
                                .withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            verified ? 'متوثقة' : 'قيد المراجعة',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: verified
                                  ? AppColors.success
                                  : AppColors.warning,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // الإحصائيات
            Row(
              children: [
                Expanded(
                  child: _statBox('طلب مكتمل', '${stats.completed}'),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _statBox(
                    'التقييم',
                    ratingCount > 0 ? avg.toStringAsFixed(1) : '0',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _statBox('سنين خبرة', '${years.toInt()}'),
                ),
              ],
            ),

            // متاح لاستقبال طلبات
            _card(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'متاح لاستقبال طلبات',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),
                        Text(
                          available ? 'أنت متاح دلوقتي' : 'مش متاح حالياً',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: available,
                    onChanged: (v) => _setAvailable(v),
                  ),
                ],
              ),
            ),

            // بياناتي
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'بياناتي',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TechEditDataScreen(),
                          ),
                        ),
                        child: const Text('تعديل'),
                      ),
                    ],
                  ),
                  _infoRow('الموبايل', phone),
                  _infoRow('التخصص', specText),
                  _infoRow('نوع السعر', priceText),
                  _infoRow('المحافظة', governorate),
                  _infoRow('المدن', cities),
                  _infoRow('نبذة', bio),
                ],
              ),
            ),

            // بيانات الدخول
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'بيانات الدخول',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.text,
                    ),
                  ),
                  _infoRow('الإيميل', email),
                  _infoRow('كلمة السر', '••••••••'),
                  _infoRow(
                    'الحالة',
                    verified ? 'متوثقة' : 'قيد المراجعة',
                  ),
                ],
              ),
            ),

            // آراء العملاء
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'آراء العملاء',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (stats.reviews.isEmpty)
                    Text(
                      'لسه مفيش آراء',
                      style: TextStyle(color: AppColors.textSoft),
                    ),
                  for (final r in stats.reviews.take(5))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        '${r['rating'] ?? ''} نجوم: ${r['review'] ?? ''}',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // القائمة
            _card(
              child: Column(
                children: [
                  _menuItem(Icons.assignment_outlined, 'طلباتي', () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => TechnicanRequstes()),
                    );
                  }),
                  _menuItem(Icons.description_outlined, 'الشروط والأحكام', () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => TechTermsScreen()),
                    );
                  }),
                  _menuItem(Icons.support_agent, 'تواصل مع الدعم',
                          () => showTechSupportSheet(context)),
                  _menuItem(Icons.logout, 'تسجيل الخروج', _logout,
                      danger: true),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }

  Widget _statBox(String label, String value) {
    return _card(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: AppColors.textSoft),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: TextStyle(fontSize: 13, color: AppColors.textSoft),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? '-' : value,
              style: TextStyle(fontSize: 13, color: AppColors.text),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, VoidCallback onTap,
      {bool danger = false}) {
    final color = danger ? AppColors.danger : AppColors.text;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
      trailing: Icon(Icons.chevron_left, color: AppColors.textSoft),
      onTap: onTap,
    );
  }
}

class _Stats {
  final int completed;
  final List<Map<String, dynamic>> reviews;

  _Stats(this.completed, this.reviews);
}