import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:final_project/theme/app_colors.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart';

const List<String> kTechSpecializations = [
  'كهرباء',
  'سباكة',
  'نجارة',
  'تكييف وتبريد',
  'نقاشة ودهانات',
  'أجهزة منزلية',
  'تنظيف',
  'خدمات اخرى',
];

class TechEditDataScreen extends StatefulWidget {
  const TechEditDataScreen({super.key});

  @override
  State<TechEditDataScreen> createState() => _TechEditDataScreenState();
}

class _TechEditDataScreenState extends State<TechEditDataScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _hourly = TextEditingController();
  String _spec = 'سباكة';
  String _payment = 'بالاتفاق';
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _hourly.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final snap = await FirebaseFirestore.instance
        .collection('technicians')
        .doc(uid)
        .get();
    final d = snap.data() ?? {};
    if (!mounted) return;
    setState(() {
      _name.text = (d['name'] ?? '').toString();
      _phone.text = (d['phone'] ?? '').toString();
      final spec = (d['specialization'] ?? '').toString();
      if (kTechSpecializations.contains(spec)) _spec = spec;
      final pay = (d['paymentType'] ?? '').toString();
      if (pay == 'بالساعة' || pay == 'بالاتفاق') _payment = pay;
      final price = d['hourlyPrice'];
      _hourly.text = price is num
          ? price.toString().replaceAll(RegExp(r'\.0$'), '')
          : '';
      _loading = false;
    });
  }

  Future<void> _save() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final name = _name.text.trim();
    final phone = _phone.text.trim();
    if (name.isEmpty || phone.isEmpty) {
      techSnack(context, 'اكتب الاسم والموبايل الأول');
      return;
    }
    double? price;
    if (_payment == 'بالساعة') {
      price = double.tryParse(_hourly.text.trim());
      if (price == null || price <= 0) {
        techSnack(context, 'اكتب سعر الساعة');
        return;
      }
    }
    setState(() => _saving = true);
    try {
      await FirebaseFirestore.instance
          .collection('technicians')
          .doc(uid)
          .update({
            'name': name,
            'phone': phone,
            'specialization': _spec,
            'paymentType': _payment,
            'hourlyPrice': price,
          });
      if (!mounted) return;
      techSnack(context, 'تم حفظ بياناتك');
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      techSnack(context, 'حصل خطأ، جرب تاني');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          title: const Text('تعديل بياناتي'),
          backgroundColor: AppColors.bg,
          elevation: 0,
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TechField(
                    label: 'الاسم',
                    hint: 'اكتب اسمك',
                    controller: _name,
                  ),
                  const SizedBox(height: 12),
                  TechField(
                    label: 'رقم الموبايل',
                    hint: 'اكتب رقم موبايلك',
                    controller: _phone,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'نوع الشغل',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final s in kTechSpecializations)
                        ChoiceChip(
                          label: Text(s),
                          selected: _spec == s,
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: _spec == s ? Colors.white : AppColors.text,
                          ),
                          onSelected: (_) => setState(() => _spec = s),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'طريقة الدفع',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final p in ['بالساعة', 'بالاتفاق'])
                        ChoiceChip(
                          label: Text(p),
                          selected: _payment == p,
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: _payment == p
                                ? Colors.white
                                : AppColors.text,
                          ),
                          onSelected: (_) => setState(() => _payment = p),
                        ),
                    ],
                  ),
                  if (_payment == 'بالساعة') ...[
                    const SizedBox(height: 12),
                    TechField(
                      label: 'سعر الساعة بالجنيه',
                      hint: 'مثلاً 120',
                      controller: _hourly,
                    ),
                  ],
                  const SizedBox(height: 24),
                  TechButton(
                    text: _saving ? 'جاري الحفظ...' : 'حفظ',
                    onPressed: _saving ? () {} : _save,
                  ),
                ],
              ),
      ),
    );
  }
}
