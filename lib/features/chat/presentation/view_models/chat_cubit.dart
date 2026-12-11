import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/chat_repo.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepo chatRepo;

  ChatCubit(this.chatRepo) : super(ChatInitial());

  Future<void> fetchUsers() async {
    emit(ChatUsersLoading());
    try {
      final users = await chatRepo.getUsers();
      emit(ChatUsersLoaded(users));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> sendMessage({
    required String receiverId,
    required String content,
  }) async {
    if (content.trim().isEmpty) return;
    await chatRepo.sendMessage(receiverId: receiverId, content: content.trim());
  }
}
