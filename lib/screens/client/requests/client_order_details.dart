
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/screens/common/chat_room_screen.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:final_project/services/requests_service.dart';
import 'package:final_project/screens/client/technicians/technicains.dart';
import 'package:flutter/material.dart';
import 'package:final_project/models/proposal_model.dart';

class ClientOrderDetails extends StatelessWidget {
  final String requestId;

  ClientOrderDetails({super.key, required this.requestId});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kBg,
        body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('Requests').doc(requestId).snapshots(),
          builder: (context, snap) {
            if (snap.hasError) {
              return EmptyState(
                icon: Icons.error_outline,
                title: 'حصلت مشكلة',
                subtitle: 'مقدرناش نحمّل الطلب.',
              );
            }

            if (!snap.hasData) {
              return Center(child: CircularProgressIndicator(color: kTeal));
            }

            final data = snap.data!.data();

            if (data == null) {
              return EmptyState(
                icon: Icons.search_off,
                title: 'الطلب مش موجود',
                subtitle: 'يمكن اتمسح.',
              );
            }

            late final ServiceRequestModel r;

            try {
              r = ServiceRequestModel.fromMap(data, snap.data!.id);
            } catch (_) {
              return EmptyState(
                icon: Icons.error_outline,
                title: 'بيانات الطلب ناقصة',
                subtitle: 'الطلب ده مش مكتمل.',
              );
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

  _Body({required this.r});

  static final List<String> _steps = [
    'تم إرسال الطلب',
    'قبول الفني',
    'الاتفاق',
    'الفني في الطريق',
    'تمت الخدمة',
  ];

  int get _currentStep {
    switch (r.status) {
      case 'pending':
        return 1;
      case 'accepted':
      case 'proposed':
        return 2;
      case 'agreed':
      case 'on_the_way':
        return 3;
      case 'tech_done':
        return 4;
      case 'completed':
      case 'rated':
        return 5;
      default:
        return 0;
    }
  }

  bool get _chatOpen => [
    'accepted',
    'proposed',
    'agreed',
    'on_the_way',
    'tech_done',
    'completed',
    'rated',
  ].contains(r.status);

  String get _bannerTitle {
    switch (r.status) {
      case 'on_the_way':
      case 'agreed':
        return 'الفني في الطريق';
      case 'tech_done':
        return 'الفني أنهى الخدمة';
      case 'completed':
      case 'rated':
        return 'تمت الخدمة';
      default:
        return statusInfo(r.status).label;
    }
  }

  String get _bannerSub {
    switch (r.status) {
      case 'accepted':
        return 'تقدر تتواصل مع الفني في الشات وتتابع حالة الطلب';
      case 'proposed':
        return 'الفني بعتلك اقتراح، راجعه ووافق أو ارفض';
      case 'agreed':
      case 'on_the_way':
        return 'تم تأكيد الاتفاق والفني في طريقه ليك';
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

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حصلت مشكلة: $e')),
      );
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
              child: Text('لأ'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('أيوه، إلغاء'),
            ),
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
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: StatefulBuilder(
          builder: (ctx, setSheet) => Padding(
            padding: EdgeInsets.fromLTRB(20, 24, 20, MediaQuery.of(ctx).viewInsets.bottom + 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'قيّم ${r.technicianName}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (i) => IconButton(
                      onPressed: () => setSheet(() => stars = i + 1),
                      icon: Icon(
                        i < stars ? Icons.star : Icons.star_border,
                        size: 34,
                        color: Color(0xffD9822B),
                      ),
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
                      borderSide: BorderSide(color: kLine),
                    ),
                  ),
                ),
                SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kTeal,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _run(context, () => RequestsService.rate(r.id, stars, ctrl.text.trim()));
                    },
                    child: Text('إرسال التقييم', style: TextStyle(fontWeight: FontWeight.bold)),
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
    height: 52,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: kTeal,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: onTap,
      child: Text(text, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
    ),
  );

  Widget _proposalCard(BuildContext context, ProposalData p) => Container(
    margin: EdgeInsets.only(top: 16),
    padding: EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: kTeal),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('اقتراح اتفاق من الفني', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kInk)),
        SizedBox(height: 14),
        _detail('السعر', '${p.priceLabel} · المدة ${p.hoursLabel}'),
        _detail('الميعاد', formatVisit(p.visitDate, p.visitTime)),
        _detail('العنوان', '${r.address}، ${r.city}'),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: _primary('تأكيد الاتفاق', () => _run(context, () => RequestsService.acceptProposal(r.id))),
            ),
            SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 52,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: kLine),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () => _run(context, () => RequestsService.rejectProposal(r.id)),
                  child: Text('رفض', style: TextStyle(color: Color(0xffC0392B))),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );

  BoxDecoration get _card => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: kLine),
  );

  @override
  Widget build(BuildContext context) {
    final info = statusInfo(r.status);
    final techName = r.technicianName.isEmpty ? 'الفني' : r.technicianName;
    final showTimeline = r.status != 'declined' && r.status != 'cancelled';
    final current = _currentStep;

    return ListView(
      padding: EdgeInsets.fromLTRB(16, 4, 16, 30),
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 8,top: 20),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: kLine),
                  ),
                  child: Icon(Icons.arrow_forward, size: 20, color: kInk),
                ),
              ),
              SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('تفاصيل الطلب', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: kInk)),
                  SizedBox(height: 5),
                  Text('طلب #${r.requestNumber}', style: TextStyle(fontSize: 13, color: kMuted)),
                ],
              ),
            ],
          ),
        ),

        SizedBox(height: 18),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: info.bg,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_bannerTitle, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: info.color)),
              SizedBox(height: 5),
              Text(_bannerSub, style: TextStyle(fontSize: 13, height: 1.6, color: info.color)),
            ],
          ),
        ),

        SizedBox(height: 18),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20),
          decoration: _card,
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: Color(0xffE6F0F1),
                child: Text(
                  techName.trim()[0].toUpperCase(),
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: kTeal),
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Text('الفني: $techName', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: kInk)),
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
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(color: kTeal, borderRadius: BorderRadius.circular(20)),
                    child: Text('شات', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        ),

        if (r.status == 'proposed' && r.proposal != null)
          _proposalCard(context, r.proposal!),

        if (showTimeline) ...[
          SizedBox(height: 18),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            decoration: _card,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('حالة الطلب', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kInk)),
                SizedBox(height: 20),
                for (int i = 0; i < _steps.length; i++)
                  _ClientTimelineRow(
                    label: _steps[i],
                    done: i < current,
                    current: i == current,
                    last: i == _steps.length - 1,
                  ),
              ],
            ),
          ),
        ],

        SizedBox(height: 18),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          decoration: _card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('تفاصيل الطلب', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kInk)),
              SizedBox(height: 18),
              _detail('المشكلة', r.problemDescription),
              _detail('العنوان', '${r.address}، ${r.city}، ${r.governorate}'),
              _detail('الموعد', formatVisit(r.visitDate, r.visitTime)),
              if (r.agreedPrice != null)
                _detail('السعر المتفق عليه', '${fmtNum(r.agreedPrice!)} ج'),
              _detail('اتبعت', formatSent(r.createdAt.toDate()).replaceFirst('اتبعت ', '')),
              if (r.status == 'rated') ...[
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 9),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 95,
                        child: Text('تقييمك', style: TextStyle(fontSize: 14, color: kMuted)),
                      ),
                      Row(
                        children: List.generate(
                          5,
                          (i) => Icon(
                            i < (r.rating ?? 0) ? Icons.star : Icons.star_border,
                            color: Color(0xffF5B400),
                            size: 21,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (r.review.isNotEmpty) _detail('تعليقك', r.review),
              ],
            ],
          ),
        ),

        SizedBox(height: 22),

        if (r.status == 'on_the_way' || r.status == 'agreed' || r.status == 'tech_done')
          _primary('تأكيد إتمام الخدمة', () => _run(context, () => RequestsService.confirmCompletion(r.id))),

        if (r.status == 'completed')
          _primary('قيّم الفني', () => _rate(context)),

        if (r.status == 'declined' || r.status == 'cancelled')
          _primary('اختار فني تاني', () => Navigator.push(context, MaterialPageRoute(builder: (_) => Technicains()))),

        if (r.status == 'pending' || r.status == 'accepted' || r.status == 'proposed')
          TextButton(
            onPressed: () => _cancel(context),
            child: Text('إلغاء الطلب', style: TextStyle(color: Color(0xffDC2626), fontWeight: FontWeight.w600)),
          ),
      ],
    );
  }

  Widget _detail(String label, String value) => Padding(
    padding: EdgeInsets.symmetric(vertical: 9),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 95,
          child: Text(label, style: TextStyle(fontSize: 14, height: 1.6, color: kMuted)),
        ),
        Expanded(
          child: Text(value, style: TextStyle(fontSize: 16, height: 1.7, color: kInk)),
        ),
      ],
    ),
  );
}

class _ClientTimelineRow extends StatelessWidget {
  final String label;
  final bool done;
  final bool current;
  final bool last;

  _ClientTimelineRow({required this.label, required this.done, required this.current, required this.last});

  @override
  Widget build(BuildContext context) {
    final Color dot = done ? Color(0xff1E9E6A) : current ? Color(0xffD9822B) : kLine;

    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: (done || current) ? dot : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: dot, width: 1.5),
                ),
                child: done ? Icon(Icons.check, size: 12, color: Colors.white) : null,
              ),
              if (!last)
                Container(width: 1.5, height: 24, color: done ? Color(0xff1E9E6A) : kLine),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 1),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  fontWeight: (done || current) ? FontWeight.w700 : FontWeight.w400,
                  color: (done || current) ? kInk : kMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
