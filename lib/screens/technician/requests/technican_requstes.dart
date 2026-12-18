
import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/screens/common/chat_room_screen.dart';
import 'package:final_project/cubit/stream_list_cubit.dart';
import 'package:final_project/repositories/data_repository.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:final_project/screens/common/notification_screen.dart';
import 'package:final_project/services/requests_service.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart'
    show TechBottomNav;
import 'package:final_project/screens/technician/messages/technican_messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/screens/technician/account/t24_account_screen.dart';
import 'package:final_project/screens/technician/requests/t10_request_details_screen.dart';
import 'package:final_project/screens/technician/requests/tech_order_flow_screen.dart';
import 'package:final_project/models/proposal_model.dart';
import 'package:final_project/screens/technician/home/tech_status_strip.dart';
import 'package:final_project/screens/technician/register/t08_notifications_permission.dart';

class TechnicanRequstes extends StatefulWidget {
  const TechnicanRequstes({super.key});

  @override
  State<TechnicanRequstes> createState() => _TechnicanRequstesState();
}

class _TechnicanRequstesState extends State<TechnicanRequstes> {
  TechTab tab = TechTab.fresh;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) askNotificationsOnce(context);
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('حصلت مشكلة: $e')));
    }
  }

  Future<bool> _confirm(String text) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          content: Text(text),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text('لأ'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('أيوه'),
            ),
          ],
        ),
      ),
    );
    return ok ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StreamListCubit<ServiceRequestModel>(
        DataRepository.technicianRequests(),
      ),
      child: BlocBuilder<
          StreamListCubit<ServiceRequestModel>,
          StreamListState<ServiceRequestModel>>(
        builder: (context, state) {
          final all = state.items;
          int count(TechTab t) =>
              all.where((r) => techTabOf(r.status) == t).length;

          final shown = all
              .where((r) => techTabOf(r.status) == tab)
              .toList();

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              backgroundColor: kBg,
              bottomNavigationBar: TechBottomNav(
                index: 0,
                onTap: (i) {
                  if (i == 1) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TechnicanMessages(),
                      ),
                    );
                  } else if (i == 2) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TechAccountScreen(),
                      ),
                    );
                  }
                },
              ),
              body: Column(
                children: [
                  ScreenHeader(
                    title: 'طلباتي',
                    subtitle: '${all.length} طلب إجمالاً',
                    trailing: GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              NotificationScreen(isTechnician: true),
                        ),
                      ),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Color(0x26FFFFFF),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.notifications_none,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    bottom: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Color(0xff134A52),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          _tabButton(
                            'جديدة',
                            TechTab.fresh,
                            count(TechTab.fresh),
                          ),
                          _tabButton(
                            'جارية',
                            TechTab.active,
                            count(TechTab.active),
                          ),
                          _tabButton(
                            'منتهية',
                            TechTab.done,
                            count(TechTab.done),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                          child: TechStatusStrip(
                            completedCount: all
                                .where(
                                  (r) =>
                                      r.status == 'completed' ||
                                      r.status == 'rated',
                                )
                                .length,
                            earnings: all
                                .where(
                                  (r) =>
                                      r.status == 'completed' ||
                                      r.status == 'rated',
                                )
                                .fold<num>(
                                  0,
                                  (sum, r) => sum + (r.agreedPrice ?? 0),
                                ),
                          ),
                        ),
                        if (state.loading)
                          Padding(
                            padding: EdgeInsets.all(30),
                            child: Center(
                              child: CircularProgressIndicator(color: kTeal),
                            ),
                          )
                        else if (state.error != null)
                          EmptyState(
                            icon: Icons.error_outline,
                            title: 'حصلت مشكلة',
                            subtitle:
                                'مقدرناش نحمّل الطلبات، جرّب تاني بعد شوية.',
                          )
                        else if (shown.isEmpty)
                          EmptyState(
                            icon: Icons.assignment_outlined,
                            title: 'مفيش طلبات هنا',
                            subtitle: 'أي طلب جديد هيظهر هنا.',
                          )
                        else
                          ...shown.map(
                            (r) => Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => _usesFlowScreen(r.status)
                                        ? TechOrderFlowScreen(requestId: r.id)
                                        : TechRequestDetailsScreen(request: r),
                                  ),
                                ),
                                child: _card(r),
                              ),
                            ),
                          ),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _tabButton(String label, TechTab value, int count) {
    final selected = tab == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => tab = value),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            '$label $count',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: selected ? kTeal : Color(0xffBAD3D7),
            ),
          ),
        ),
      ),
    );
  }

  bool _usesFlowScreen(String status) => [
        'accepted',
        'proposed',
        'agreed',
        'on_the_way',
        'tech_done',
        'completed',
        'rated',
      ].contains(status);

  Widget _card(ServiceRequestModel r) {
    final info = statusInfo(r.status);
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kLine),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'طلب #${r.requestNumber}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: kInk,
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: info.bg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  info.label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: info.color,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          _line(
            Icons.person_outline,
            r.clientName.isEmpty ? 'عميل' : r.clientName,
          ),
          SizedBox(height: 6),
          Text(
            r.problemDescription,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 14, color: kInk),
          ),
          SizedBox(height: 8),
          _line(Icons.location_on_outlined, '${r.city}، ${r.governorate}'),
          SizedBox(height: 4),
          _line(Icons.schedule, formatVisit(r.visitDate, r.visitTime)),
          if (r.agreedPrice != null) ...[
            SizedBox(height: 4),
            _line(
              Icons.payments_outlined,
              'السعر المتفق عليه: ${fmtNum(r.agreedPrice!)} ج',
            ),
          ],
          SizedBox(height: 12),
          _actions(r),
        ],
      ),
    );
  }

  Widget _line(IconData icon, String text) => Row(
        children: [
          Icon(icon, size: 16, color: kMuted),
          SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 12, color: kMuted),
            ),
          ),
        ],
      );

  Widget _primary(String text, VoidCallback onTap) => SizedBox(
        height: 44,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: kTeal,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: onTap,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );

  Widget _outlined(String text, Color color, VoidCallback onTap) => SizedBox(
        height: 44,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: color,
            side: BorderSide(color: color),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: onTap,
          child: Text(text, style: TextStyle(fontSize: 13)),
        ),
      );

  void _openChat(ServiceRequestModel r) {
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

  Widget _actions(ServiceRequestModel r) {
    switch (r.status) {
      case 'pending':
        return Row(
          children: [
            Expanded(
              flex: 2,
              child: _primary(
                'قبول الطلب',
                () => _run(() => RequestsService.accept(r.id)),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _outlined('رفض', Color(0xffC0392B), () async {
                if (await _confirm('متأكد إنك عايز تعتذر عن الطلب؟')) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TechRequestDetailsScreen(request: r),
                    ),
                  );
                }
              }),
            ),
          ],
        );
      case 'accepted':
        return Row(
          children: [
            Expanded(
              flex: 2,
              child: _primary('الشات وابعت اقتراح', () => _openChat(r)),
            ),
          ],
        );
      case 'proposed':
        return Row(
          children: [
            Expanded(
              child: Text(
                'اقتراحك مستني رد العميل',
                style: TextStyle(fontSize: 13, color: kMuted),
              ),
            ),
            _outlined('الشات', kTeal, () => _openChat(r)),
          ],
        );
      case 'agreed':
        return Row(
          children: [
            Expanded(
              flex: 2,
              child: _primary(
                'أنا في الطريق',
                () => _run(() => RequestsService.onTheWay(r.id)),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _outlined('الشات', kTeal, () => _openChat(r)),
            ),
          ],
        );
      case 'on_the_way':
        return Row(
          children: [
            Expanded(
              flex: 2,
              child: _primary(
                'خلّصت الخدمة',
                () => _run(() => RequestsService.techDone(r.id)),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _outlined('الشات', kTeal, () => _openChat(r)),
            ),
          ],
        );
      case 'tech_done':
        return Row(
          children: [
            Expanded(
              child: Text(
                'في انتظار تأكيد العميل',
                style: TextStyle(fontSize: 13, color: kMuted),
              ),
            ),
            _outlined('الشات', kTeal, () => _openChat(r)),
          ],
        );
      case 'rated':
        return Text(
          'تقييم العميل: ${'★' * (r.rating ?? 0)}',
          style: TextStyle(fontSize: 13, color: Color(0xffD9822B)),
        );
      default:
        return SizedBox.shrink();
    }
  }
}
