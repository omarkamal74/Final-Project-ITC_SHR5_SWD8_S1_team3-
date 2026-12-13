import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/widgets/custom_bottomNavigation.dart';
import 'package:final_project/cubit/stream_list_cubit.dart';
import 'package:final_project/repositories/data_repository.dart';
import 'package:final_project/models/notification_model.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationScreen extends StatelessWidget {
  final bool isTechnician;
  const NotificationScreen({super.key, this.isTechnician = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StreamListCubit<NotificationModel>(
          DataRepository.notifications(isTechnician: isTechnician)),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: kBg,
          bottomNavigationBar: isTechnician
              ? null
              : CustomBottomnavigation(current_index: 0, alwaysNavigate: true),
          body: SafeArea(
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.maybePop(context),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                              color: Color(0xffF1F5F6), shape: BoxShape.circle),
                          child: Icon(Icons.arrow_forward,
                              size: 20, color: kInk),
                        ),
                      ),
                      SizedBox(width: 12),
                      Text('الإشعارات',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: kInk)),
                    ],
                  ),
                ),
                Divider(height: 1, color: kLine),
                Expanded(
                  child: BlocBuilder<StreamListCubit<NotificationModel>,
                      StreamListState<NotificationModel>>(
                    builder: (context, state) {
                      if (state.loading) {
                        return Center(
                            child: CircularProgressIndicator(color: kTeal));
                      }
                      if (state.error != null) {
                        return EmptyState(
                          icon: Icons.error_outline,
                          title: 'حصلت مشكلة',
                          subtitle: 'مقدرناش نحمّل الإشعارات، جرّب تاني بعد شوية.',
                        );
                      }
                      if (state.items.isEmpty) {
                        return EmptyState(
                          icon: Icons.notifications_none,
                          title: 'مفيش إشعارات',
                          subtitle: 'أي حاجة تحصل في طلباتك هتظهر هنا.',
                        );
                      }
                      return ListView.separated(
                        padding: EdgeInsets.all(16),
                        itemCount: state.items.length,
                        separatorBuilder: (_, __) => SizedBox(height: 10),
                        itemBuilder: (context, i) {
                          final n = state.items[i];
                          return Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: kLine),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(n.text,
                                    style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: n.read
                                            ? FontWeight.normal
                                            : FontWeight.w700,
                                        color: kInk)),
                                SizedBox(height: 4),
                                Text(relativeTime(n.createdAt),
                                    style: TextStyle(
                                        fontSize: 11, color: kMuted)),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
