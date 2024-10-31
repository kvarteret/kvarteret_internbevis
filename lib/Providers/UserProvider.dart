import 'package:flutter/foundation.dart';
import 'package:intern_bevis_kvarteret/Models/User.dart';
import '../services/auth_service.dart';

class UserProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final AuthService _authService = AuthService();

  UserProvider() {
    _loadSavedUser();
  }

  Future<void> _loadSavedUser() async {
    final credentials = await _authService.getSavedCredentials();
    if (credentials['email'] != null && credentials['accessToken'] != null) {
      await fetchUser(credentials['email']!, credentials['accessToken']!);
    }
  }

  void updateUser(User? user) {
    _user = user;
    notifyListeners();
  }

  Future<void> fetchUser(String email, String accessToken) async {
    _isLoading = true;
    notifyListeners();

    try {
      final userData =
          await _authService.getInternkortInformation(email, accessToken);
      if (userData != null) {
        _user = userData;
        _error = null;
      } else {
        _error = 'Failed to fetch user data';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.clearCredentials();
    updateUser(null);
  }
}
