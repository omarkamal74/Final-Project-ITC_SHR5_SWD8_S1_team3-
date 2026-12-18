import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/models/technician_model.dart';
import 'package:final_project/screens/client/requests/request_service.dart';
import 'package:final_project/widgets/custom_bottomNavigation.dart';
import 'package:flutter/material.dart';

class TechnicainProfile extends StatelessWidget{
  final TechnicianModel technician;
  TechnicainProfile({super.key,required this.technician,});

  static const _teal = Color(0xff195b66);
  static const _ink = Color(0xff13242B);
  static const _muted = Color(0xff6B7C84);
  static const _line = Color(0xffE3EBED);
  static const _amber = Color(0xffD9822B);

  String get _specialization => technician.specialization == 'خدمات اخرى'
      ? (technician.otherSpecialization ?? 'خدمات اخرى')
      : technician.specialization;

  String _num(num n) => n % 1 == 0 ? n.toInt().toString() : n.toStringAsFixed(1);

  BoxDecoration get _card => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _line),
      );

  Widget _sectionCard({required String title, IconData? icon, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: _card,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title,
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold, color: _ink)),
              if (icon != null) ...[
                SizedBox(width: 6),
                Icon(icon, size: 16, color: _ink),
              ],
            ],
          ),
          SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: _card,
        child: Column(
          children: [
            Text(value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.bold, color: _ink)),
            SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 11, color: _muted)),
          ],
        ),
      ),
    );
  }

  Widget _stars(int n) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 5; i++)
            Icon(i < n ? Icons.star : Icons.star_border,
                size: 14, color: _amber),
        ],
      );

  Widget _reviews() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('technicians')
          .doc(technician.id)
          .collection('reviews')
          .orderBy('createdAt', descending: true)
          .limit(10)
          .snapshots(),
      builder: (context, snap) {
        final docs = snap.data?.docs ?? [];
        if (docs.isEmpty) {
          return Text('لسه محدش قيّمه. أول عميل يخلص معاه ويقيّمه هيظهر هنا.',
              style: TextStyle(fontSize: 12, color: _muted, height: 1.5));
        }
        return Column(
          children: [
            for (var i = 0; i < docs.length; i++) ...[
              if (i > 0) Divider(height: 20, color: _line),
              _reviewItem(docs[i].data()),
            ],
          ],
        );
      },
    );
  }

  Widget _reviewItem(Map<String, dynamic> d) {
    final stars = (d['rating'] ?? 0) as num;
    final text = (d['review'] ?? '').toString();
    final name = (d['clientName'] ?? '').toString();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (name.isNotEmpty)
              Text(name,
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600, color: _ink)),
            Spacer(),
            _stars(stars.toInt()),
          ],
        ),
        if (text.isNotEmpty) ...[
          SizedBox(height: 4),
          Text(text, style: TextStyle(fontSize: 12, color: _muted, height: 1.5)),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final initial = technician.name.trim().isEmpty
        ? '؟'
        : technician.name.trim()[0].toUpperCase();
    final cities = technician.cities.isNotEmpty
        ? technician.cities
        : (technician.governorate.isEmpty ? <String>[] : [technician.governorate]);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xfff6f9f9),
        bottomNavigationBar:
            CustomBottomnavigation(current_index: 0, alwaysNavigate: true),
        body: SafeArea(
          bottom: false,
          child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance
                .collection('technicians')
                .doc(technician.id)
                .snapshots(),
            builder: (context, snap) {
              final d = snap.data?.data() ?? {};
              final ratingSum = (d['ratingSum'] ?? 0) as num;
              final ratingCount = (d['ratingCount'] ?? 0) as num;
              final completed = (d['completedCount'] ?? 0) as num;
              final rating = ratingCount == 0 ? null : ratingSum / ratingCount;

              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.maybePop(context),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: _line)),
                            child: Icon(Icons.arrow_forward,
                                size: 20, color: _ink),
                          ),
                        ),
                        SizedBox(width: 12),
                        Text('بيانات الفني',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: _ink)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 22, horizontal: 16),
                          decoration: _card,
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 36,
                                backgroundColor: Color(0xffe6eef0),
                                backgroundImage: (technician.profileImage != null &&
                                        technician.profileImage!.startsWith('http'))
                                    ? NetworkImage(technician.profileImage!)
                                    : null,
                                child: (technician.profileImage != null &&
                                        technician.profileImage!.startsWith('http'))
                                    ? null
                                    : Text(initial,
                                        style: TextStyle(
                                            fontSize: 34,
                                            fontWeight: FontWeight.w500,
                                            color: _teal)),
                              ),
                              SizedBox(height: 12),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(technician.name,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: _ink)),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(Icons.verified_outlined,
                                      size: 16, color: Color(0xff1E9E6A)),
                                ],
                              ),
                              SizedBox(height: 4),
                              Text(_specialization,
                                  style: TextStyle(fontSize: 12, color: _muted)),
                              SizedBox(height: 6),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (rating != null) ...[
                                    Text(_num(double.parse(rating.toStringAsFixed(1))),
                                        style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: _amber)),
                                    SizedBox(width: 2),
                                    Icon(Icons.star, size: 15, color: _amber),
                                    SizedBox(width: 4),
                                    Text('(${_num(ratingCount)} تقييم)',
                                        style: TextStyle(fontSize: 12, color: _muted)),
                                  ] else
                                    Text('لسه مفيش تقييمات',
                                        style: TextStyle(fontSize: 12, color: _muted)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        Center(
                          child: Text(
                              'الأسعار بدون مواد، والمواد بتتحسب بعد المعاينة بموافقتك.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11, color: _muted)),
                        ),
                        SizedBox(height: 12),

                        Row(
                          children: [
                            _statCard(_num(completed), 'طلب مكتمل'),
                            SizedBox(width: 10),
                            _statCard(
                                technician.hourlyPrice == null
                                    ? 'بالاتفاق'
                                    : '${technician.hourlyPrice!.toStringAsFixed(0)} ج/ساعة',
                                'السعر'),
                            SizedBox(width: 10),
                            _statCard('${technician.yearsOfExperience}', 'سنين خبرة'),
                          ],
                        ),
                        SizedBox(height: 12),

                        _sectionCard(
                          title: 'عن الفني',
                          child: Text(
                              technician.workDescription.trim().isEmpty
                                  ? 'مفيش نبذة لسه.'
                                  : technician.workDescription,
                              style: TextStyle(fontSize: 12, color: _muted, height: 1.6)),
                        ),
                        SizedBox(height: 12),

                        _sectionCard(
                          title: 'المناطق اللي بيغطيها',
                          icon: Icons.location_on_outlined,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final c in cities)
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Color(0xffe6eef0),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Color(0xffd5e0e3)),
                                  ),
                                  child: Text(c,
                                      style: TextStyle(fontSize: 11, color: _teal)),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),

                        _sectionCard(title: 'تقييمات العملاء', child: _reviews()),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.fromLTRB(16, 4, 16, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 54,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xff195b66),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (context) =>
                                        RequestService(technician: technician,),));
                              },
                              child: Text("أطلب الأن",style: TextStyle(fontSize: 18,
                                fontWeight: FontWeight.bold,color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        GestureDetector(
                          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('الشات بيتفتح بعد ما الفني يقبل طلبك'))),
                          child: Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: _line),
                            ),
                            child: Icon(Icons.chat_bubble_outline, size: 20, color: _ink),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

}
