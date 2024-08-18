import 'package:intern_bevis_kvarteret/main.dart';
import '../Models/User.dart';

class UserService {
  Future<User> fetchUser(String email) async {
    try {
      var response =
          await supabase.from('User').select().eq('email', email).single();
      return User.fromJson(response);
    } catch (error) {
      throw Exception('Failed to fetch user: $error');
    }
  }

  Future<bool> userExists(String email) async {
    try {
      var response =
          await supabase.from('User').select().eq('email', email).maybeSingle();
      return response != null;
    } catch (error) {
      throw Exception('Failed to check if user exists: $error');
    }
  }
}
