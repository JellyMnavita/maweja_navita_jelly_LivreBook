import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthController _controller = AuthController();
  final AuthService _authService = AuthService();

  UserModel? user;
  bool loading = false;
  String? error;

  AuthProvider() {
    _checkCurrentUser();
  }

  Future<void> _checkCurrentUser() async {
    final isLoggedIn = await _authService.isUserLoggedIn();
    if (isLoggedIn) {
      user = await _authService.getLocalUser();
      notifyListeners();
    }
  }

  Future<bool> register(String fullName, String email, String password) async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      user = await _controller.register(fullName, email, password);
      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      error = e.toString();
      user = null;
      loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      user = await _controller.login(email, password);
      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      error = e.toString();
      user = null;
      loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      user = await _controller.signInWithGoogle();
      loading = false;
      notifyListeners();
      return user != null;
    } catch (e) {
      error = e.toString();
      user = null;
      loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signInWithTwitter() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      user = await _controller.signInWithTwitter();
      loading = false;
      notifyListeners();
      return user != null;
    } catch (e) {
      error = e.toString();
      user = null;
      loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> isUserLoggedIn() async {
    return await _controller.isUserLoggedIn();
  }

  Future<void> logout() async {
    await _controller.logout();
    user = null;
    notifyListeners();
  }
}
