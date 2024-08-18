import 'package:intern_bevis_kvarteret/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  Future<void> signInWithPhoneNumber(String phoneNumber) async {}

  Future<void> signInWithEmail(String email) async {
    await supabase.auth.signInWithOtp(email: email);
  }

  Future<AuthResponse> verifyOTP(String otp, String email) async {
    final AuthResponse response = await supabase.auth
        .verifyOTP(email: email, type: OtpType.email, token: otp);
    return response;
  }

  Future<bool> isSignedIn() async {
    return supabase.auth.currentUser != null;
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  Stream<User?> get currentUser => supabase.auth.onAuthStateChange.map((event) {
        return event.session?.user;
      });

  String? getCurrentUserEmail() {
    return supabase.auth.currentUser?.email;
  }
}
