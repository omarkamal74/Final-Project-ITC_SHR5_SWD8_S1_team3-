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

// ================= T10: تفاصيل الطلب =================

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
      : AppColors.border;

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: TextStyle(
            fontWeight: (done || current) ? FontWeight.w700 : FontWeight.w400,
            color: (done || current) ? AppColors.text : AppColors.textSoft,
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
    final reason =
    await showRejectReasonSheet(context, widget.request.requestNumber);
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

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    final info = statusInfo(r.status);
    final pending = r.status == 'pending';
    final progress = _progressIndex(r.status);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          backgroundColor: AppColors.bg,
          elevation: 0,
          foregroundColor: AppColors.text,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'تفاصيل الطلب',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              Text(
                'طلب #${r.requestNumber}',
                style: TextStyle(fontSize: 12, color: AppColors.textSoft),
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (pending) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'طلب جديد',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'راجع التفاصيل وقرّر تقبل ولا لأ',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],

              TechCard(
                child: Row(
                  children: [
                    OutlinedButton(
                      onPressed: _openChat,
                      child: const Text('شات'),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TechCustomerInfoScreen(request: r),
                        ),
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'العميل: ${r.clientName}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.text,
                                ),
                              ),
                              Text(
                                '${r.city}، ${r.governorate}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSoft,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 10),
                          CircleAvatar(
                            backgroundColor: AppColors.gold,
                            child: Text(
                              _initial(r.clientName),
                              style: TextStyle(color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              TechCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'حالة الطلب',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    Text(
                      info.label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: info.color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _timelineRow('تم إرسال الطلب', 0, progress),
                    _timelineRow('قبول الفني', 1, progress),
                    _timelineRow('الاتفاق', 2, progress),
                    _timelineRow('الفني في الطريق', 3, progress),
                    _timelineRow('تمت الخدمة', 4, progress),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              TechCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'المشكلة',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSoft,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      r.problemDescription,
                      style: TextStyle(height: 1.5, color: AppColors.text),
                    ),
                  ],
                ),
              ),

              if (pending) ...[
                const SizedBox(height: 20),
                TechButton(
                  text: 'قبول الطلب',
                  onPressed: _busy ? () {} : _accept,
                ),
                const SizedBox(height: 12),
                TechButton(
                  text: 'اعتذار',
                  style: TechButtonStyle.outline,
                  onPressed: _busy ? () {} : _decline,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ================= T11: سبب الاعتذار =================

Future<String?> showRejectReasonSheet(BuildContext context, int requestNumber) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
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
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'سبب الاعتذار',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'طلب #${widget.requestNumber}',
              style: TextStyle(color: AppColors.textSoft, fontSize: 13),
            ),
            const SizedBox(height: 16),
            TechField(
              label: 'اكتب السبب',
              hint: 'اكتب سبب الاعتذار',
              controller: _controller,
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            TechButton(text: 'إرسال', onPressed: _send),
          ],
        ),
      ),
    );
  }
}

// ================= T12: بيانات العميل =================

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

  // بيحسب الطلبات بين الفني ده والعميل ده بس، لأن القواعد مش بتسمح بقراءة طلبات غيره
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

  Widget _statBox(String value, String label) {
    return Expanded(
      child: TechCard(
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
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
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          title: Text(
            'بيانات العميل',
            style: TextStyle(color: AppColors.text),
          ),
          backgroundColor: AppColors.bg,
          elevation: 0,
          foregroundColor: AppColors.text,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TechCard(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: AppColors.gold,
                      child: Text(
                        _initial(name),
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${r.city}، ${r.governorate}',
                      style: TextStyle(color: AppColors.textSoft, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FutureBuilder<_ClientStats>(
                future: _statsFuture,
                builder: (context, snap) {
                  final s = snap.data;
                  return Row(
                    children: [
                      _statBox(s == null ? '-' : '${s.completed}', 'خدمات مكتملة'),
                      const SizedBox(width: 8),
                      _statBox(s == null ? '-' : '${s.total}', 'إجمالي الطلبات'),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              Text(
                'رقم التليفون مخفي، والتواصل من الشات بس.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSoft, fontSize: 13),
              ),
              const Spacer(),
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