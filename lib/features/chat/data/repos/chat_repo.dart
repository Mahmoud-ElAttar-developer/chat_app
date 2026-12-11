import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/message_model.dart';
import '../models/user_model.dart';

class ChatRepo {
  final SupabaseClient _supabase = Supabase.instance.client;

  String get currentUserId => _supabase.auth.currentUser!.id;

  Future<List<UserModel>> getUsers() async {
    final data = await _supabase
        .from('profiles')
        .select()
        .neq('id', currentUserId);
    return (data as List).map((e) => UserModel.fromJson(e)).toList();
  }

  Stream<List<MessageModel>> getMessagesStream(String receiverId) {
    return _supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: true)
        .map((rows) {
          return rows
              .map((json) => MessageModel.fromJson(json))
              .where((msg) =>
                  (msg.senderId == currentUserId && msg.receiverId == receiverId) ||
                  (msg.senderId == receiverId && msg.receiverId == currentUserId))
              .toList();
        });
  }

  Future<void> sendMessage({
    required String receiverId,
    required String content,
  }) async {
    await _supabase.from('messages').insert({
      'sender_id': currentUserId,
      'receiver_id': receiverId,
      'content': content,
    });
  }
}
