import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  bool _isAuthenticated = false;
  String _userName = '';

  bool get isAuthenticated => _isAuthenticated;
  String get userName => _userName;

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    // Mock de login
    if (email == "admin@forca.com" && password == "123456") {
      _isAuthenticated = true;
      _userName = "Cícero"; // você pode mudar isso depois para API real
      notifyListeners();
      return true;
    }

    return false;
  }

  void logout() {
    _isAuthenticated = false;
    _userName = '';
    notifyListeners();
  }
}
