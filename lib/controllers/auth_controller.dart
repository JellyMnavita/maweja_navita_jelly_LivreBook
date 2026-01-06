import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthController {
  final AuthService _service = AuthService();

  Future<UserModel?> register(
      String fullName,
      String email,
      String password) async {

    return await _service.register(
      fullName: fullName,
      email: email,
      password: password,
    );
  }

  Future<UserModel?> login(String email, String password) async {
    return await _service.login(
      email: email,
      password: password,
    );
  }

  Future<UserModel?> signInWithGoogle() async {
    return await _service.signInWithGoogle();
  }

  Future<UserModel?> signInWithTwitter() async {
    return await _service.signInWithTwitter();
  }


  Future<bool> isUserLoggedIn() async {
    return await _service.isUserLoggedIn();
  }

  Future<void> logout() async {
    await _service.logout();
  }
}
