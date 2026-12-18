import 'package:final_project/widgets/chats_list.dart';
import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/cubit/stream_list_cubit.dart';
import 'package:final_project/repositories/data_repository.dart';
import 'package:final_project/models/chat_model.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart'
    show TechBottomNav;
import 'package:final_project/screens/technician/requests/technican_requstes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/screens/technician/account/t24_account_screen.dart';

class TechnicanMessages extends StatelessWidget {
  const TechnicanMessages({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          StreamListCubit<ChatModel>(DataRepository.chats(isTechnician: true)),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: kBg,
          bottomNavigationBar: TechBottomNav(
            index: 1,
            onTap: (i) {
              if (i == 0) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => TechnicanRequstes()),
                );
              } else if (i == 2) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => TechAccountScreen()),
                );
              }
            },
          ),
          body: Column(
            children: [
              ScreenHeader(title: 'رسايلي', subtitle: 'شاتات طلباتك'),
              Expanded(
                child: ChatsList(
                  isTechnician: true,
                  emptySubtitle: 'لما تقبل طلب هيظهر الشات هنا.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
