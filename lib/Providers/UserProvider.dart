import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/auth_service.dart';
import '../Models/User.dart';
import '../Services/UserService.dart';

class UserProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final UserService _userService = UserService();
  final AuthService _authService = AuthService();

  UserProvider() {
    _authService.currentUser.listen((user) {
      if (user != null) {
        fetchUser(user.email!);
      } else {
        _user = null;
        notifyListeners();
      }
    });
  }

  void updateUser(User user) {
    _user = user;
    notifyListeners();
  }

  Future<void> fetchUser(String email) async {
    _isLoading = true;
    notifyListeners();

    try {
      _user = await _userService.fetchUser(email);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
