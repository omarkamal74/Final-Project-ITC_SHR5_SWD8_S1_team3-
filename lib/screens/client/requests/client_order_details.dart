import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/screens/common/chat_room_screen.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:final_project/services/requests_service.dart';
import 'package:final_project/screens/client/technicians/technicains.dart';
import 'package:flutter/material.dart';

class ClientOrderDetails extends StatelessWidget {
  final String requestId;
  const ClientOrderDetails({super.key, required this.requestId});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kBg,
        body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('Requests')
              .doc(requestId)
              .snapshots(),
          builder: (context, snap) {
            if (snap.hasError) {
              return EmptyState(
                  icon: Icons.error_outline,
                  title: 'حصلت مشكلة',
                  subtitle: 'مقدرناش نحمّل الطلب.');
            }
            if (!snap.hasData) {
              return Center(
                  child: CircularProgressIndicator(color: kTeal));
            }
            final data = snap.data!.data();
            if (data == null) {
              return EmptyState(
                  icon: Icons.search_off,
                  title: 'الطلب مش موجود',
                  subtitle: 'يمكن اتمسح.');
            }
            late final ServiceRequestModel r;
            try {
              r = ServiceRequestModel.fromMap(data, snap.data!.id);
            } catch (_) {
              return EmptyState(
                  icon: Icons.error_outline,
                  title: 'بيانات الطلب ناقصة',
                  subtitle: 'الطلب ده مش مكتمل.');
            }
            return _Body(r: r);
          },
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final ServiceRequestModel r;
  const _Body({required this.r});

  static const _steps = [
    'تم إرسال الطلب',
    'الفني قبل الطلب',
    'الفني في الطريق',
    'تمت الخدمة',
  ];

  int get _activeStep {
    switch (r.status) {
      case 'accepted':
        return 1;
      case 'on_the_way':
      case 'tech_done':
        return 2;
      case 'completed':
      case 'rated':
        return 3;
      default:
        return 0;
    }
  }

  bool get _chatOpen => [
        'accepted',
        'on_the_way',
        'tech_done',
        'completed',
        'rated'
      ].contains(r.status);

  String get _bannerSub {
    switch (r.status) {
      case 'accepted':
        return 'تقدر تتواصل مع الفني في الشات وتتابع حالة الطلب';
      case 'on_the_way':
        return 'الفني في طريقه ليك';
      case 'tech_done':
        return 'أكّد استلامك للخدمة لو خلصت';
      case 'completed':
        return 'قيّم الفني عشان تساعد غيرك';
      case 'rated':
        return 'شكراً على تقييمك';
      case 'declined':
        return 'تقدر تختار فني تاني';
      case 'cancelled':
        return 'الطلب اتلغى';
      default:
        return 'هنبلغك أول ما الفني يرد على طلبك';
    }
  }

  Future<void> _run(BuildContext context, Future<void> Function() f) async {
    try {
      await f();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('حصلت مشكلة: $e')));
    }
  }

  Future<void> _cancel(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          content: Text('متأكد إنك عايز تلغي الطلب؟'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('لأ')),
            TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text('أيوه، إلغاء')),
          ],
        ),
      ),
    );
    if (ok == true && context.mounted) {
      _run(context, () => RequestsService.cancel(r.id));
    }
  }

  void _rate(BuildContext context) {
    int stars = 5;
    final ctrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: StatefulBuilder(
          builder: (ctx, setSheet) => Padding(
            padding: EdgeInsets.fromLTRB(
                20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('قيّم ${r.technicianName}',
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (i) => IconButton(
                      onPressed: () => setSheet(() => stars = i + 1),
                      icon: Icon(i < stars ? Icons.star : Icons.star_border,
                          size: 34, color: Color(0xffD9822B)),
                    ),
                  ),
                ),
                TextField(
                  controller: ctrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'اكتب تعليقك (اختياري)',
                    filled: true,
                    fillColor: Color(0xffF6F9F9),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: kLine)),
                  ),
                ),
                SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kTeal,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _run(context,
                          () => RequestsService.rate(r.id, stars, ctrl.text.trim()));
                    },
                    child: Text('إرسال التقييم',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _primary(String text, VoidCallback onTap) => SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: kTeal,
            foregroundColor: Colors.white,
            elevation: 0,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          onPressed: onTap,
          child: Text(text,
              style:
                  TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        ),
      );

  BoxDecoration get _card => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kLine),
      );

  @override
  Widget build(BuildContext context) {
    final info = statusInfo(r.status);
    final techName = r.technicianName.isEmpty ? 'الفني' : r.technicianName;
    final showTimeline = r.status != 'declined' && r.status != 'cancelled';

    return ListView(
      padding: EdgeInsets.fromLTRB(
          16, MediaQuery.of(context).padding.top + 12, 16, 24),
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: kLine)),
                child: Icon(Icons.arrow_forward, size: 20, color: kInk),
              ),
            ),
            SizedBox(width: 12),
            Text('طلب #${r.requestNumber}',
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold, color: kInk)),
          ],
        ),
        SizedBox(height: 14),

        Container(
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: info.bg,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(info.label,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: info.color)),
              SizedBox(height: 2),
              Text(_bannerSub,
                  style: TextStyle(fontSize: 12, color: info.color)),
            ],
          ),
        ),
        SizedBox(height: 12),

        Container(
          padding: EdgeInsets.all(14),
          decoration: _card,
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xffE6F0F1),
                child: Text(techName.trim()[0].toUpperCase(),
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: kTeal)),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text('الفني: $techName',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: kInk)),
              ),
              if (_chatOpen)
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatRoomScreen(
                        requestId: r.id,
                        title: techName,
                        subtitle: 'طلب #${r.requestNumber}',
                        isTechnician: false,
                      ),
                    ),
                  ),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                        color: kTeal, borderRadius: BorderRadius.circular(20)),
                    child: Text('شات',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        ),

        if (showTimeline) ...[
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(16),
            decoration: _card,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('حالة الطلب',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: kInk)),
                SizedBox(height: 10),
                for (int i = 0; i < _steps.length; i++)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      children: [
                        Icon(
                          i <= _activeStep
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          size: 20,
                          color: i <= _activeStep ? kTeal : kLine,
                        ),
                        SizedBox(width: 10),
                        Text(_steps[i],
                            style: TextStyle(
                                fontSize: 13,
                                color: i <= _activeStep ? kInk : kMuted)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],

        SizedBox(height: 12),
        Container(
          padding: EdgeInsets.all(16),
          decoration: _card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('تفاصيل الطلب',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold, color: kInk)),
              SizedBox(height: 10),
              _detail('المشكلة', r.problemDescription),
              _detail('العنوان', '${r.address}، ${r.city}، ${r.governorate}'),
              _detail('الموعد', formatVisit(r.visitDate, r.visitTime)),
              _detail('اتبعت', formatSent(r.createdAt.toDate()).replaceFirst('اتبعت ', '')),
              if (r.status == 'rated') ...[
                _detail('تقييمك', '${'★' * (r.rating ?? 0)}'),
                if (r.review.isNotEmpty) _detail('تعليقك', r.review),
              ],
            ],
          ),
        ),
        SizedBox(height: 16),

        if (r.status == 'tech_done')
          _primary('تأكيد إتمام الخدمة',
              () => _run(context, () => RequestsService.confirmCompletion(r.id))),
        if (r.status == 'completed') _primary('قيّم الفني', () => _rate(context)),
        if (r.status == 'declined' || r.status == 'cancelled')
          _primary(
              'اختار فني تاني',
              () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => Technicains()))),
        if (r.status == 'pending' || r.status == 'accepted')
          TextButton(
            onPressed: () => _cancel(context),
            child: Text('إلغاء الطلب',
                style: TextStyle(
                    color: Color(0xffDC2626), fontWeight: FontWeight.w600)),
          ),
      ],
    );
  }

  Widget _detail(String label, String value) => Padding(
        padding: EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                width: 70,
                child: Text(label,
                    style: TextStyle(fontSize: 12, color: kMuted))),
            Expanded(
                child: Text(value,
                    style: TextStyle(fontSize: 13, color: kInk))),
          ],
        ),
      );
}
