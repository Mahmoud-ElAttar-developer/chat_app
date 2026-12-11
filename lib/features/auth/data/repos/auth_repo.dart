import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepo {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<void> login({required String email, required String password}) async {
    await _supabase.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final res = await _supabase.auth.signUp(email: email, password: password);
    if (res.user != null) {
      await _supabase.from('profiles').insert({
        'id': res.user!.id,
        'name': name,
        'email': email,
      });
    }
  }

  Future<void> logout() async {
    await _supabase.auth.signOut();
  }
}
