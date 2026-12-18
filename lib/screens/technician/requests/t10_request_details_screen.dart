import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:final_project/screens/common/chat_room_screen.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:final_project/services/requests_service.dart';
import 'package:final_project/screens/technician/account/t24_account_screen.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart';
import 'package:final_project/screens/technician/messages/technican_messages.dart';
import 'package:final_project/theme/app_colors.dart';

String _initial(String name) => name.isEmpty ? '؟' : name.substring(0, 1);

int _progressIndex(String status) {
  switch (status) {
    case 'pending':
      return 1;
    case 'accepted':
      return 2;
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

Widget _timelineRow(String label, int index, int progress) {
  final done = index < progress;
  final current = index == progress;
  final Color dotColor = done
      ? AppColors.success
      : current
          ? AppColors.warning
          : Color(0xffCBD5E1);

  return Padding(
    padding: EdgeInsets.only(bottom: index == 4 ? 0 : 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: (done || current) ? dotColor : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: dotColor, width: 1.5),
              ),
              child: done
                  ? Icon(Icons.check, size: 12, color: Colors.white)
                  : null,
            ),
            if (index != 4)
              Container(
                width: 1.5,
                height: 24,
                color: done ? AppColors.success : Color(0xffCBD5E1),
              ),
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
                fontWeight: (done || current)
                    ? FontWeight.w700
                    : FontWeight.w400,
                color: (done || current)
                    ? AppColors.text
                    : AppColors.textSoft,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class TechRequestDetailsScreen extends StatefulWidget {
  final ServiceRequestModel request;

  const TechRequestDetailsScreen({super.key, required this.request});

  @override
  State<TechRequestDetailsScreen> createState() =>
      _TechRequestDetailsScreenState();
}

class _TechRequestDetailsScreenState extends State<TechRequestDetailsScreen> {
  bool _busy = false;

  Future<void> _accept() async {
    setState(() => _busy = true);
    try {
      await RequestsService.accept(widget.request.id);
      if (!mounted) return;
      Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      techSnack(context, 'ما اتقبلش الطلب، جرّب تاني');
    }
  }

  Future<void> _decline() async {
    final reason = await showRejectReasonSheet(
      context,
      widget.request.requestNumber,
    );
    if (reason == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await RequestsService.decline(widget.request.id, reason: reason);
      if (!mounted) return;
      Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      techSnack(context, 'ما اترفضش الطلب، جرّب تاني');
    }
  }

  void _openChat() {
    final r = widget.request;
    if (r.status == 'pending') {
      techSnack(context, 'الشات يتفتح بعد ما تقبل الطلب');
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatRoomScreen(
          requestId: r.id,
          title: r.clientName,
          subtitle: 'طلب #${r.requestNumber}',
          isTechnician: true,
        ),
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 95,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: AppColors.textSoft,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                height: 1.7,
                color: AppColors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    final info = statusInfo(r.status);
    final pending = r.status == 'pending';
    final progress = _progressIndex(r.status);
    final clientName = r.clientName.isEmpty ? 'العميل' : r.clientName;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xffF6F9F9),
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 30),
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 8, top: 20),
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
                          border: Border.all(color: Color(0xffEDF1F3)),
                        ),
                        child: Icon(
                          Icons.arrow_forward,
                          size: 20,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'تفاصيل الطلب',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'طلب #${r.requestNumber}',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSoft,
                          ),
                        ),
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
                    Text(
                      info.label,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: info.color,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      pending
                          ? 'راجع تفاصيل الطلب وحدد إذا كنت هتقدر تنفذه.'
                          : 'تابع حالة الطلب وتواصل مع العميل من خلال الشات.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: info.color,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Color(0xffEDF1F3)),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Color(0xffE6F0F1),
                      child: Text(
                        _initial(clientName),
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TechCustomerInfoScreen(request: r),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'العميل: $clientName',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.text,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              '${r.city}، ${r.governorate}',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (!pending)
                      GestureDetector(
                        onTap: _openChat,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'شات',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 18),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Color(0xffEDF1F3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'حالة الطلب',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                    SizedBox(height: 20),
                    _timelineRow('تم إرسال الطلب', 0, progress),
                    _timelineRow('قبول الفني', 1, progress),
                    _timelineRow('الاتفاق', 2, progress),
                    _timelineRow('الفني في الطريق', 3, progress),
                    _timelineRow('تمت الخدمة', 4, progress),
                  ],
                ),
              ),
              SizedBox(height: 18),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Color(0xffEDF1F3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'تفاصيل الطلب',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                    SizedBox(height: 18),
                    _detail('المشكلة', r.problemDescription),
                    _detail('العنوان', '${r.address}، ${r.city}، ${r.governorate}'),
                    _detail('الموعد', formatVisit(r.visitDate, r.visitTime)),
                  ],
                ),
              ),
              if (pending) ...[
                SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _busy ? null : _accept,
                    child: Text(
                      'قبول الطلب',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Color(0xffEDF1F3)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _busy ? null : _decline,
                    child: Text(
                      'اعتذار',
                      style: TextStyle(
                        color: Color(0xffC0392B),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Future<String?> showRejectReasonSheet(
  BuildContext context,
  int requestNumber,
) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _RejectReasonSheet(requestNumber: requestNumber),
  );
}

class _RejectReasonSheet extends StatefulWidget {
  final int requestNumber;

  const _RejectReasonSheet({required this.requestNumber});

  @override
  State<_RejectReasonSheet> createState() => _RejectReasonSheetState();
}

class _RejectReasonSheetState extends State<_RejectReasonSheet> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      techSnack(context, 'اكتب سبب الاعتذار الأول');
      return;
    }
    Navigator.pop(context, text);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        decoration: BoxDecoration(
          color: Color(0xffF6F9F9),
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 5,
                decoration: BoxDecoration(
                  color: Color(0xffCBD5E1),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 22),
            Text(
              'سبب الاعتذار',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'طلب #${widget.requestNumber}',
              style: TextStyle(color: AppColors.textSoft, fontSize: 13),
            ),
            SizedBox(height: 18),
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Color(0xffE2E8F0)),
              ),
              child: TechField(
                label: 'اكتب السبب',
                hint: 'اكتب سبب الاعتذار',
                controller: _controller,
                maxLines: 3,
              ),
            ),
            SizedBox(height: 18),
            TechButton(text: 'إرسال', onPressed: _send),
          ],
        ),
      ),
    );
  }
}

class _ClientStats {
  final int completed;
  final int total;

  _ClientStats({required this.completed, required this.total});
}

class TechCustomerInfoScreen extends StatefulWidget {
  final ServiceRequestModel request;

  const TechCustomerInfoScreen({super.key, required this.request});

  @override
  State<TechCustomerInfoScreen> createState() => _TechCustomerInfoScreenState();
}

class _TechCustomerInfoScreenState extends State<TechCustomerInfoScreen> {
  late final Future<_ClientStats> _statsFuture;

  @override
  void initState() {
    super.initState();
    _statsFuture = _loadStats();
  }

  Future<_ClientStats> _loadStats() async {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final snap = await FirebaseFirestore.instance
        .collection('Requests')
        .where('technician_id', isEqualTo: uid)
        .where('client_id', isEqualTo: widget.request.clientId)
        .get();

    var completed = 0;
    for (final doc in snap.docs) {
      final status = (doc.data()['status'] ?? '').toString();
      if (status == 'completed' || status == 'rated') completed++;
    }
    return _ClientStats(completed: completed, total: snap.docs.length);
  }

  Widget _statBox(String value, String label, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Color(0xffEDF1F3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.035),
              blurRadius: 14,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 23),
            SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),
            SizedBox(height: 5),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSoft, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    final name = r.clientName.isEmpty ? 'عميل' : r.clientName;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xffF6F9F9),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(20, 12, 20, 18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x0A000000),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Color(0xffF6F9F9),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Color(0xffE2E8F0)),
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'بيانات العميل',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Color(0xffEAF4F6),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.person_outline_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: Color(0xffEDF1F3)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.035),
                              blurRadius: 14,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Color(0xffDCEAEC),
                                  width: 2,
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 39,
                                backgroundColor: Color(0xffE6F0F1),
                                child: Text(
                                  _initial(name),
                                  style: TextStyle(
                                    fontSize: 27,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 14),
                            Text(
                              name,
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: AppColors.text,
                              ),
                            ),
                            SizedBox(height: 7),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 16,
                                  color: AppColors.textSoft,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  '${r.city}، ${r.governorate}',
                                  style: TextStyle(
                                    color: AppColors.textSoft,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 18),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'ملخص التعاملات',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      FutureBuilder<_ClientStats>(
                        future: _statsFuture,
                        builder: (context, snap) {
                          final s = snap.data;
                          return Row(
                            children: [
                              _statBox(
                                s == null ? '-' : '${s.completed}',
                                'خدمات مكتملة',
                                Icons.task_alt_rounded,
                              ),
                              SizedBox(width: 12),
                              _statBox(
                                s == null ? '-' : '${s.total}',
                                'إجمالي الطلبات',
                                Icons.receipt_long_outlined,
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 18),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Color(0xffEAF4F6),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Color(0xffD5E7E9)),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.lock_outline_rounded,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'رقم التليفون مخفي، والتواصل من الشات بس.',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 13,
                                  height: 1.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: TechBottomNav(
          index: 0,
          onTap: (i) {
            if (i == 0) {
              Navigator.popUntil(context, (route) => route.isFirst);
            } else if (i == 1) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => TechnicanMessages()),
                (route) => route.isFirst,
              );
            } else {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => TechAccountScreen()),
                (route) => route.isFirst,
              );
            }
          },
        ),
      ),
    );
  }
}