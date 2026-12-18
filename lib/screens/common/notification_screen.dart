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
        DataRepository.notifications(isTechnician: isTechnician),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: kBg,
          appBar: AppBar(
            backgroundColor: kTeal,
            elevation: 0,
            title: Text(
              'الإشعارات',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            iconTheme: IconThemeData(color: Colors.white),
          ),
          bottomNavigationBar: isTechnician
              ? null
              : CustomBottomnavigation(current_index: 0, alwaysNavigate: true),
          body: SafeArea(
            child: BlocBuilder<
                StreamListCubit<NotificationModel>,
                StreamListState<NotificationModel>
              >(
              builder: (context, state) {
                if (state.loading) {
                  return Center(
                    child: CircularProgressIndicator(color: kTeal),
                  );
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
                  separatorBuilder: (_, __) => SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final n = state.items[i];
                    return Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Color(0xffD5E5E5)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: kTeal.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.notifications_active_outlined,
                              color: kTeal,
                              size: 21,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  n.text,
                                  style: TextStyle(
                                    fontSize: 13,
                                    height: 1.6,
                                    fontWeight: n.read
                                        ? FontWeight.normal
                                        : FontWeight.w700,
                                    color: kInk,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.access_time,
                                      size: 13,
                                      color: kMuted,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      relativeTime(n.createdAt),
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: kMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          if (!n.read)
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: kTeal,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}