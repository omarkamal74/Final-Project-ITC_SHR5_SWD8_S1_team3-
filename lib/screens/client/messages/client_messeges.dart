
import 'package:final_project/widgets/chats_list.dart';
import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/widgets/custom_bottomNavigation.dart';
import 'package:final_project/cubit/stream_list_cubit.dart';
import 'package:final_project/repositories/data_repository.dart';
import 'package:final_project/models/chat_model.dart';
import 'package:final_project/screens/client/technicians/technicains.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClientMesseges extends StatelessWidget {
  const ClientMesseges({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          StreamListCubit<ChatModel>(DataRepository.chats(isTechnician: false)),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: kBg,
          bottomNavigationBar: CustomBottomnavigation(current_index: 2),
          body: Column(
            children: [
              ScreenHeader(
                title: 'رسايلي',
                subtitle: 'كل شاتاتك مع الفنيين في مكان واحد',
              ),
              SizedBox(height: 12),
              Expanded(
                child: ChatsList(
                  emptySubtitle:
                      'لما تبعتي طلب ويرضى الفني، هيفتحلك شات معاه هنا.',
                  emptyButtonText: 'اطلب خدمة',
                  onEmptyAction: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => Technicains()),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
