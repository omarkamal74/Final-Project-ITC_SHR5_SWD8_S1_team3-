import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/cubit/stream_list_cubit.dart';
import 'package:final_project/models/chat_model.dart';
import 'package:final_project/screens/common/chat_room_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatsList extends StatelessWidget {
  final String emptySubtitle;
  final String? emptyButtonText;
  final VoidCallback? onEmptyAction;
  final bool isTechnician;

  const ChatsList({
    super.key,
    this.isTechnician = false,
    required this.emptySubtitle,
    this.emptyButtonText,
    this.onEmptyAction,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StreamListCubit<ChatModel>, StreamListState<ChatModel>>(
      builder: (context, state) {
        if (state.loading) {
          return Center(child: CircularProgressIndicator(color: kTeal));
        }
        if (state.error != null) {
          return EmptyState(
            icon: Icons.error_outline,
            title: 'حصلت مشكلة',
            subtitle: 'مقدرناش نحمّل الرسايل، جرّب تاني بعد شوية.',
          );
        }
        if (state.items.isEmpty) {
          return EmptyState(
            icon: Icons.chat_bubble_outline,
            title: 'مفيش رسايل لسه',
            subtitle: emptySubtitle,
            buttonText: emptyButtonText,
            onPressed: onEmptyAction,
          );
        }
        return ListView.separated(
          padding: EdgeInsets.all(16),
          itemCount: state.items.length,
          separatorBuilder: (_, __) => SizedBox(height: 10),
          itemBuilder: (context, i) {
            final chat = state.items[i];
            final initial = chat.otherName.trim().isEmpty
                ? '؟'
                : chat.otherName.trim()[0].toUpperCase();
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatRoomScreen(
                    requestId: chat.id,
                    title: chat.otherName,
                    subtitle: 'طلب #${chat.requestNumber}',
                    isTechnician: isTechnician,
                  ),
                ),
              ),
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: kLine),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Color(0xffE6EEF0),
                      child: Text(
                        initial,
                        style: TextStyle(
                          color: kTeal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chat.otherName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: kInk,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            chat.lastMessage,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12, color: kMuted),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '#${chat.requestNumber}',
                      style: TextStyle(fontSize: 11, color: kMuted),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
