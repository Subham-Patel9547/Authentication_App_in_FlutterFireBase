import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _authService = AuthService();

  Future<UserCredential> login(String email, String password) async {
    return await _authService.login(email, password);
  }

  Future<UserCredential> signup(String email, String password) async {
    return await _authService.signup(email, password);
  }

  Future<void> forgotPassword(String email) async {
    await _authService.resetPassword(email);
  }

  Future<void> logout() async {
    await _authService.logout();
  }
}
