import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends ChangeNotifier {
  final String baseUrl = "http://10.0.2.2:8082";

  bool _isAuthenticated = false;
  String _userName = '';
  String? _token;

  bool get isAuthenticated => _isAuthenticated;
  String get userName => _userName;
  String? get token => _token;

  AuthService() {
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString("token");

    if (savedToken != null) {
      _token = savedToken;
      _isAuthenticated = true;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "senha": password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        _token = data["token"];
        _userName = email;
        _isAuthenticated = true;

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", _token!);

        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");

    _isAuthenticated = false;
    _userName = '';
    _token = null;

    notifyListeners();
  }
}
