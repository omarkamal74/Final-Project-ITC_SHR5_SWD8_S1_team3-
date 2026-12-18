import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:final_project/models/proposal_model.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:final_project/screens/common/chat_room_screen.dart';
import 'package:final_project/screens/technician/requests/t10_request_details_screen.dart'
    show TechCustomerInfoScreen;
import 'package:final_project/screens/technician/shared/tech_widgets.dart';
import 'package:final_project/services/requests_service.dart';
import 'package:final_project/theme/app_colors.dart';

class TechOrderFlowScreen extends StatelessWidget {
  final String requestId;

  const TechOrderFlowScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('Requests')
          .doc(requestId)
          .snapshots(),
      builder: (context, snap) {
        Widget body;
        ServiceRequestModel? r;
        if (snap.hasError) {
          body = const Center(child: Text('مقدرناش نحمّل الطلب'));
        } else if (!snap.hasData) {
          body = Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        } else if (snap.data!.data() == null) {
          body = const Center(child: Text('الطلب مش موجود'));
        } else {
          try {
            r = ServiceRequestModel.fromMap(snap.data!.data()!, snap.data!.id);
            body = _FlowBody(r: r);
          } catch (_) {
            body = const Center(child: Text('بيانات الطلب ناقصة'));
          }
        }

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: AppColors.bg,
            appBar: AppBar(
              backgroundColor: AppColors.bg,
              elevation: 0,
              foregroundColor: AppColors.text,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'تفاصيل الطلب',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                  if (r != null)
                    Text(
                      'طلب #${r.requestNumber}',
                      style: TextStyle(fontSize: 12, color: AppColors.textSoft),
                    ),
                ],
              ),
            ),
            body: body,
          ),
        );
      },
    );
  }
}

int _currentStep(String status) {
  switch (status) {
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

class _FlowBody extends StatefulWidget {
  final ServiceRequestModel r;

  const _FlowBody({required this.r});

  @override
  State<_FlowBody> createState() => _FlowBodyState();
}

class _FlowBodyState extends State<_FlowBody> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } catch (_) {
      if (mounted) techSnack(context, 'حصلت مشكلة، جرّب تاني');
    }
    if (mounted) setState(() => _busy = false);
  }

  void _openChat() {
    final r = widget.r;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatRoomScreen(
          requestId: r.id,
          title: r.clientName.isEmpty ? 'العميل' : r.clientName,
          subtitle: 'طلب #${r.requestNumber}',
          isTechnician: true,
        ),
      ),
    );
  }

  _BannerData _banner() {
    final r = widget.r;
    switch (r.status) {
      case 'accepted':
        return _BannerData(
          'اتفق مع العميل',
          'اتفقوا في الشات على السعر والميعاد، وبعدها ابعت اقتراحك من الشات.',
          const Color(0xffEAF4F6),
          AppColors.primary,
        );
      case 'proposed':
        return _BannerData(
          'اقتراحك مستني رد العميل',
          'هنبلغك أول ما العميل يوافق أو يرفض.',
          const Color(0xffEAF4F6),
          AppColors.primary,
        );
      case 'agreed':
        return _BannerData(
          'تم الاتفاق',
          'ميعاد التنفيذ: ${formatVisit(r.visitDate, r.visitTime)}',
          const Color(0xffE8F6F0),
          AppColors.success,
        );
      case 'on_the_way':
        return _BannerData(
          'إنت في الطريق',
          'العميل وافق على الاقتراح. اضغط "تم التنفيذ" لما تخلص الشغل.',
          const Color(0xffEAF4F6),
          AppColors.primary,
        );
      case 'tech_done':
        return _BannerData(
          'في انتظار تأكيد العميل',
          'العميل هيأكد استلام الخدمة، وهنبلغك أول ما يرد.',
          const Color(0xffFDF3E6),
          AppColors.warning,
        );
      case 'rated':
        return _BannerData(
          'تمت الخدمة',
          'العميل قيّمك ${r.rating ?? 0} نجوم.',
          const Color(0xffE8F6F0),
          AppColors.success,
        );
      case 'completed':
        return _BannerData(
          'تمت الخدمة',
          'العميل أكّد إتمام الخدمة.',
          const Color(0xffE8F6F0),
          AppColors.success,
        );
      default:
        final info = statusInfo(r.status);
        return _BannerData(info.label, '', info.bg, info.color);
    }
  }

  Widget _bannerCard(_BannerData b) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: b.bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            b.title,
            style: TextStyle(fontWeight: FontWeight.w700, color: b.fg),
          ),
          if (b.sub.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(b.sub, style: TextStyle(fontSize: 12, color: b.fg)),
          ],
        ],
      ),
    );
  }

  Widget _clientCard() {
    final r = widget.r;
    final name = r.clientName.isEmpty ? 'العميل' : r.clientName;
    return TechCard(
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => TechCustomerInfoScreen(request: r),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.gold,
                  child: Text(
                    name.substring(0, 1),
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'العميل: $name',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    Text(
                      '${r.city}، ${r.governorate}',
                      style: TextStyle(fontSize: 12, color: AppColors.textSoft),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: _openChat,
            icon: const Icon(Icons.chat_bubble_outline, size: 16),
            label: const Text('شات'),
          ),
        ],
      ),
    );
  }

  Widget _proposalCard(ProposalData p, {required bool agreed}) {
    final r = widget.r;
    Widget line(String t) => Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(t, style: TextStyle(fontSize: 13, color: AppColors.text)),
    );
    return TechCard(
      borderColor: agreed ? AppColors.success : AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            agreed ? 'تفاصيل الاتفاق' : 'اقتراحك مستني رد الطرف التاني',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: agreed ? AppColors.success : AppColors.primary,
            ),
          ),
          line('السعر ${p.priceLabel} · المدة ${p.hoursLabel}'),
          line('الميعاد: ${formatVisit(p.visitDate, p.visitTime)}'),
          line('العنوان: ${r.address}، ${r.city}'),
        ],
      ),
    );
  }

  Widget _timeline() {
    const labels = [
      'تم إرسال الطلب',
      'قبول الفني',
      'الاتفاق',
      'الفني في الطريق',
      'تمت الخدمة',
    ];
    final current = _currentStep(widget.r.status);
    return TechCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'حالة الطلب',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < labels.length; i++)
            _TimelineRow(
              label: labels[i],
              done: i < current,
              current: i == current,
              last: i == labels.length - 1,
            ),
        ],
      ),
    );
  }

  Widget _problemCard() {
    final r = widget.r;
    Widget item(String label, String value) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: AppColors.textSoft),
          ),
          const SizedBox(height: 2),
          Text(value, style: TextStyle(height: 1.5, color: AppColors.text)),
        ],
      ),
    );
    return TechCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          item('المشكلة', r.problemDescription),
          item('العنوان', '${r.address}، ${r.city}، ${r.governorate}'),
          if (r.agreedPrice != null)
            item('السعر المتفق عليه', '${fmtNum(r.agreedPrice!)} ج'),
        ],
      ),
    );
  }

  Widget? _action() {
    final r = widget.r;
    switch (r.status) {
      case 'accepted':
        return TechButton(
          text: 'افتح الشات وابعت اقتراح',
          onPressed: _openChat,
        );
      case 'proposed':
        return TechButton(
          text: 'افتح الشات',
          style: TechButtonStyle.outline,
          onPressed: _openChat,
        );
      case 'agreed':
        return TechButton(
          text: 'أنا في الطريق',
          onPressed: _busy
              ? () {}
              : () => _run(() => RequestsService.onTheWay(r.id)),
        );
      case 'on_the_way':
        return TechButton(
          text: 'تم التنفيذ',
          onPressed: _busy
              ? () {}
              : () => _run(() => RequestsService.techDone(r.id)),
        );
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.r;
    final p = r.proposal;
    final action = _action();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _bannerCard(_banner()),
          const SizedBox(height: 12),
          _clientCard(),
          const SizedBox(height: 12),
          if (p != null && r.status == 'proposed') ...[
            _proposalCard(p, agreed: false),
            const SizedBox(height: 12),
          ],
          if (p != null &&
              (r.status == 'agreed' ||
                  r.status == 'on_the_way' ||
                  r.status == 'tech_done' ||
                  r.status == 'completed' ||
                  r.status == 'rated')) ...[
            _proposalCard(p, agreed: true),
            const SizedBox(height: 12),
          ],
          _timeline(),
          const SizedBox(height: 12),
          _problemCard(),
          if (action != null) ...[const SizedBox(height: 20), action],
        ],
      ),
    );
  }
}

class _BannerData {
  final String title;
  final String sub;
  final Color bg;
  final Color fg;

  _BannerData(this.title, this.sub, this.bg, this.fg);
}

class _TimelineRow extends StatelessWidget {
  final String label;
  final bool done;
  final bool current;
  final bool last;

  const _TimelineRow({
    required this.label,
    required this.done,
    required this.current,
    required this.last,
  });

  @override
  Widget build(BuildContext context) {
    final Color dot = done
        ? AppColors.success
        : current
        ? AppColors.warning
        : AppColors.border;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: (done || current) ? dot : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: dot, width: 1.5),
              ),
              child: done
                  ? const Icon(Icons.check, size: 11, color: Colors.white)
                  : null,
            ),
            if (!last)
              Container(
                width: 1.5,
                height: 18,
                color: done ? AppColors.success : AppColors.border,
              ),
          ],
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
    );
  }
}
