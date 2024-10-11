import 'package:intern_bevis_kvarteret/services/auth_service.dart';

import '../Models/User.dart';

class UserService {
  final AuthService _authService = AuthService();

  Future<User?> fetchUser(String email, String accessToken) async {
    try {
      return await _authService.getInternkortInformation(email, accessToken);
    } catch (error) {
      throw Exception('Failed to fetch user: $error');
    }
  }

  Future<bool> userExists(String email) async {
    try {
      // We'll use the requestAccessToken method to check if the user exists
      return await _authService.requestAccessToken(email);
    } catch (error) {
      throw Exception('Failed to check if user exists: $error');
    }
  }
}
