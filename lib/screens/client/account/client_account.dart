
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/screens/technician/account/t02_terms_screen.dart';
import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/widgets/custom_bottomNavigation.dart';
import 'package:final_project/widgets/custom_dropdown.dart';
import 'package:final_project/widgets/custom_textfield.dart';
import 'package:final_project/screens/client/requests/client_requstes.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/stream_list_cubit.dart';
import 'package:final_project/repositories/data_repository.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:final_project/models/user_model.dart';
import 'package:final_project/screens/auth/start_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

class ClientAccount extends StatefulWidget {
  const ClientAccount({super.key});

  @override
  State<ClientAccount> createState() => _ClientAccountState();
}

class _ClientAccountState extends State<ClientAccount> {
  final formKey = GlobalKey<FormState>();
  final nameC = TextEditingController();
  final phoneC = TextEditingController();

  late final StreamListCubit<ServiceRequestModel> requestsCubit;

  UserModel? user;
  bool loading = true;
  bool editing = false;
  bool saving = false;
  String? gov;
  String? city;

  String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  @override
  void initState() {
    super.initState();
    requestsCubit = StreamListCubit<ServiceRequestModel>(
      DataRepository.clientRequests(),
    );
    _load();
  }

  @override
  void dispose() {
    nameC.dispose();
    phoneC.dispose();
    requestsCubit.close();
    super.dispose();
  }

  Future<void> _load() async {
    final uid = _uid;
    if (uid == null) {
      setState(() => loading = false);
      return;
    }
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
      if (doc.data() != null) {
        user = UserModel.fromMap(doc.data()!);
      }
    } catch (e) {
      debugPrint('Load account error: $e');
    }
    if (!mounted) return;
    setState(() => loading = false);
  }

  void _startEdit() {
    final u = user;
    if (u == null) return;
    nameC.text = u.name;
    phoneC.text = u.phone;
    gov = u.governorate;
    city = u.city;
    setState(() => editing = true);
  }

  Future<void> _save() async {
    if (!formKey.currentState!.validate()) return;
    if (gov == null || city == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('اختار المحافظة والمدينة')));
      return;
    }
    final uid = _uid;
    if (uid == null) return;

    setState(() => saving = true);
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).update({
        'name': nameC.text.trim(),
        'phone': phoneC.text.trim(),
        'governorate': gov,
        'city': city,
      });
      user!
        ..name = nameC.text.trim()
        ..phone = phoneC.text.trim()
        ..governorate = gov!
        ..city = city!;
      if (!mounted) return;
      context.read<GovernorateCubit>().getUserData();
      setState(() {
        editing = false;
        saving = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('تم حفظ بياناتك')));
    } catch (e) {
      if (!mounted) return;
      setState(() => saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('تعذر الحفظ: $e')));
    }
  }

  Future<void> _logout() async {
    try {
      await GoogleSignIn.instance.signOut();
    } catch (_) {}
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => StartPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kBg,
        bottomNavigationBar: CustomBottomnavigation(current_index: 3),
        body: loading
            ? Center(child: CircularProgressIndicator(color: kTeal))
            : user == null
            ? EmptyState(
                icon: Icons.person_outline,
                title: 'مش لاقيين بيانات حسابك',
                subtitle: 'جرّب تسجل خروج وتدخل تاني.',
              )
            : ListView(
                padding: EdgeInsets.zero,
                children: [
                  _header(user!),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _stats(),
                        SizedBox(height: 14),
                        editing ? _editCard() : _infoCard(user!),
                        SizedBox(height: 14),
                        _menu(),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _header(UserModel u) {
    final initial = u.name.trim().isEmpty
        ? '؟'
        : u.name.trim()[0].toUpperCase();
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).padding.top + 12,
        20,
        20,
      ),
      decoration: BoxDecoration(
        color: kTeal,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xffF2D9A6),
            child: Text(
              initial,
              style: TextStyle(
                color: kTeal,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  u.name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  u.email,
                  style: TextStyle(color: Color(0xffBAD3D7), fontSize: 12),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: Color(0xffBAD3D7),
                    ),
                    SizedBox(width: 2),
                    Text(
                      '${u.city}، ${u.governorate}',
                      style: TextStyle(color: Color(0xffBAD3D7), fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stats() {
    return BlocBuilder<
      StreamListCubit<ServiceRequestModel>,
      StreamListState<ServiceRequestModel>
    >(
      bloc: requestsCubit,
      builder: (context, state) {
        final total = state.items.length;
        final done = state.items
            .where((r) => r.status == 'completed' || r.status == 'rated')
            .length;
        return Row(
          children: [
            Expanded(child: _statBox('$total', 'إجمالي الطلبات')),
            SizedBox(width: 10),
            Expanded(child: _statBox('$done', 'خدمات مكتملة')),
          ],
        );
      },
    );
  }

  Widget _statBox(String value, String label) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: kInk,
            ),
          ),
          SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 12, color: kMuted)),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: kLine),
  );

  Widget _infoCard(UserModel u) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'بياناتي',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: kInk,
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: _startEdit,
                child: Row(
                  children: [
                    Text(
                      'تعديل',
                      style: TextStyle(
                        fontSize: 13,
                        color: kTeal,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.edit_outlined, size: 14, color: kTeal),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          _infoRow(Icons.person_outline, u.name),
          Divider(height: 22, color: kLine),
          _infoRow(Icons.phone_outlined, u.phone),
          Divider(height: 22, color: kLine),
          _infoRow(Icons.location_on_outlined, '${u.city}، ${u.governorate}'),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: kMuted),
        SizedBox(width: 10),
        Expanded(
          child: Text(text, style: TextStyle(fontSize: 14, color: kInk)),
        ),
      ],
    );
  }

  Widget _editCard() {
    final cubit = context.read<GovernorateCubit>();
    final governorates = cubit.state.governorates;
    final cities = cubit.citiesByGovernorate[gov] ?? <String>[];

    return Container(
      padding: EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'بياناتي',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: kInk,
              ),
            ),
            SizedBox(height: 12),
            CustomTextfield(
              controller: nameC,
              text: 'الاسم',
              color: Color(0xffEEF3F4),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'اكتب اسمك' : null,
            ),
            SizedBox(height: 10),
            CustomTextfield(
              controller: phoneC,
              text: 'رقم الموبايل',
              color: Color(0xffEEF3F4),
              validator: (v) => (v == null || v.trim().length < 10)
                  ? 'رقم الموبايل غير صحيح'
                  : null,
            ),
            SizedBox(height: 12),
            Text('المحافظة', style: TextStyle(fontSize: 12, color: kMuted)),
            SizedBox(height: 6),
            CustomDropdown(
              key: ValueKey('gov'),
              hint: 'اختر المحافظة',
              items: governorates,
              selectedValue: governorates.contains(gov) ? gov : null,
              onChanged: (v) => setState(() {
                gov = v;
                city = null;
              }),
            ),
            SizedBox(height: 12),
            Text('المدينة', style: TextStyle(fontSize: 12, color: kMuted)),
            SizedBox(height: 6),
            CustomDropdown(
              key: ValueKey('city_$gov'),
              hint: 'اختر المدينة',
              items: cities,
              selectedValue: cities.contains(city) ? city : null,
              enabled: cities.isNotEmpty,
              onChanged: (v) => setState(() => city = v),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kTeal,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: saving ? null : _save,
                      child: saving
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              'حفظ',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kTeal,
                        side: BorderSide(color: kTeal),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: saving
                          ? null
                          : () => setState(() => editing = false),
                      child: Text('إلغاء'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _menu() {
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _menuItem('طلباتي', kInk, Icons.chevron_left, () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => ClientRequstes()),
              (route) => false,
            );
          }),
          Divider(height: 1, color: kLine),
          _menuItem('الشروط والأحكام', kInk, Icons.chevron_left, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => TechTermsScreen()),
            );
          }),
          Divider(height: 1, color: kLine),
          _menuItem('تسجيل الخروج', Color(0xffC0392B), Icons.logout, _logout),
        ],
      ),
    );
  }

  Widget _menuItem(
    String title,
    Color color,
    IconData trailing,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Spacer(),
            Icon(trailing, size: 18, color: color == kInk ? kMuted : color),
          ],
        ),
      ),
    );
  }
}
