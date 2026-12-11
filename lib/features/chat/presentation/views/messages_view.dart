import 'package:chat_app/core/theme/app_colors.dart';
import 'package:chat_app/core/utils/service_locator.dart';
import 'package:chat_app/features/chat/data/models/message_model.dart';
import 'package:chat_app/features/chat/data/models/user_model.dart';
import 'package:chat_app/features/chat/data/repos/chat_repo.dart';
import 'package:chat_app/features/chat/presentation/view_models/chat_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MessagesView extends StatefulWidget {
  final UserModel receiver;
  const MessagesView({super.key, required this.receiver});

  @override
  State<MessagesView> createState() => _MessagesViewState();
}

class _MessagesViewState extends State<MessagesView> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _send(ChatCubit cubit) {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    _messageController.clear();
    cubit.sendMessage(receiverId: widget.receiver.id, content: text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
     create: (_) => ChatCubit(getIt.get<ChatRepo>()),
      child: Builder(
        builder: (context) {
          final cubit = context.read<ChatCubit>();
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.primaryPurple,
              foregroundColor: AppColors.white,
              title: Text(widget.receiver.name),
            ),
            body: Column(
              children: [
                Expanded(
                  child: StreamBuilder<List<MessageModel>>(
                    stream: cubit.getMessagesStream(widget.receiver.id),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final messages = snapshot.data ?? [];
                      if (messages.isEmpty) {
                        return const Center(child: Text('Say hello!'));
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final msg = messages[index];
                          final isMe = msg.senderId == cubit.currentUserId;
                          return Align(
                            alignment: isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isMe
                                    ? AppColors.primaryPurple
                                    : AppColors.cardGrey,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                msg.content,
                                style: TextStyle(
                                  color: isMe
                                      ? AppColors.white
                                      : AppColors.black,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: const InputDecoration(
                            hintText: 'Type a message...',
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      CircleAvatar(
                        backgroundColor: AppColors.primaryPurple,
                        child: IconButton(
                          icon: const Icon(Icons.send, color: AppColors.white),
                          onPressed: () => _send(cubit),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
