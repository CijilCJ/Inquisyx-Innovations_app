import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';

class SupabaseAuthRepository implements AuthRepository {
  final SupabaseClient _supabaseClient;

  SupabaseAuthRepository(this._supabaseClient);

  @override
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String username,
    required String mobileNumber,
  }) async {
    final response = await _supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {'username': username, 'mobile_number': mobileNumber},
    );

    if (response.user != null) {
      // Also insert into profiles table
      await _supabaseClient.from('profiles').upsert({
        'id': response.user!.id,
        'email': email,
        'username': username,
        'mobile_number': mobileNumber,
      });
    }

    return response;
  }

  @override
  Future<void> signInWithGoogle() async {
    final String? redirectTo =
        kIsWeb ? null : 'io.supabase.inquisyx://login-callback';

    await _supabaseClient.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: redirectTo,
    );
  }

  @override
  Future<void> signOut() async {
    await _supabaseClient.auth.signOut();
  }

  @override
  Future<UserModel?> getUserProfile() async {
    final user = _supabaseClient.auth.currentUser;
    if (user == null) return null;

    try {
      final response =
          await _supabaseClient
              .from('profiles')
              .select()
              .eq('id', user.id)
              .single();

      return UserModel.fromJson(response);
    } catch (e) {
      // Fallback to metadata if table is not set up correctly or empty
      return UserModel(
        id: user.id,
        email: user.email ?? '',
        username: user.userMetadata?['username'] ?? 'User',
        mobileNumber: user.userMetadata?['mobile_number'] ?? '',
      );
    }
  }

  @override
  Session? get currentSession => _supabaseClient.auth.currentSession;

  @override
  User? get currentUser => _supabaseClient.auth.currentUser;
}
