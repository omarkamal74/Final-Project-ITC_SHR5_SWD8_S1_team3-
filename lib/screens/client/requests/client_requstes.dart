import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/widgets/custom_bottomNavigation.dart';
import 'package:final_project/widgets/request_card.dart';
import 'package:final_project/cubit/stream_list_cubit.dart';
import 'package:final_project/repositories/data_repository.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:final_project/screens/client/requests/client_order_details.dart';
import 'package:final_project/screens/client/technicians/technicains.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClientRequstes extends StatefulWidget {
  const ClientRequstes({super.key});

  @override
  State<ClientRequstes> createState() => _ClientRequstesState();
}

class _ClientRequstesState extends State<ClientRequstes> {
  RequestTab tab = RequestTab.active;

  void _newRequest(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Technicains()));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          StreamListCubit<ServiceRequestModel>(DataRepository.clientRequests()),
      child:
          BlocBuilder<
            StreamListCubit<ServiceRequestModel>,
            StreamListState<ServiceRequestModel>
          >(
            builder: (context, state) {
              final all = state.items;
              int count(RequestTab t) =>
                  all.where((r) => statusInfo(r.status).tab == t).length;
              final shown = all
                  .where((r) => statusInfo(r.status).tab == tab)
                  .toList();

              return Directionality(
                textDirection: TextDirection.rtl,
                child: Scaffold(
                  backgroundColor: kBg,
                  bottomNavigationBar: CustomBottomnavigation(current_index: 1),
                  body: Column(
                    children: [
                      ScreenHeader(
                        title: 'طلباتي',
                        subtitle: '${all.length} طلب إجمالاً',
                        trailing: GestureDetector(
                          onTap: () => _newRequest(context),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0x26FFFFFF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '+ طلب جديد',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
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
                                'جارية',
                                RequestTab.active,
                                count(RequestTab.active),
                              ),
                              _tabButton(
                                'منتهية',
                                RequestTab.finished,
                                count(RequestTab.finished),
                              ),
                              _tabButton(
                                'ملغية',
                                RequestTab.cancelled,
                                count(RequestTab.cancelled),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(child: _body(context, state, shown)),
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }

  Widget _tabButton(String label, RequestTab value, int count) {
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

  Widget _body(
    BuildContext context,
    StreamListState<ServiceRequestModel> state,
    List<ServiceRequestModel> shown,
  ) {
    if (state.loading) {
      return Center(child: CircularProgressIndicator(color: kTeal));
    }
    if (state.error != null) {
      return EmptyState(
        icon: Icons.error_outline,
        title: 'حصلت مشكلة',
        subtitle: 'مقدرناش نحمّل طلباتك، جرّب تاني بعد شوية.',
      );
    }
    if (shown.isEmpty) {
      return EmptyState(
        icon: Icons.assignment_outlined,
        title: 'مفيش طلبات هنا',
        subtitle: 'لما تبعتي طلب هيظهر هنا.',
        buttonText: 'اطلب خدمة',
        onPressed: () => _newRequest(context),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: shown.length,
      itemBuilder: (context, i) {
        final r = shown[i];
        return RequestCard(
          request: r,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ClientOrderDetails(requestId: r.id),
            ),
          ),
        );
      },
    );
  }
}
