import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

abstract class AuthRepository {
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  });
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String username,
    required String mobileNumber,
  });
  Future<void> signInWithGoogle();
  Future<void> signOut();
  Future<UserModel?> getUserProfile();
  Session? get currentSession;
  User? get currentUser;
}
