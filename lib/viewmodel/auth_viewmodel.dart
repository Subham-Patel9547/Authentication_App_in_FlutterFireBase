import 'package:flutter/material.dart';
import '../repository/auth_repopsitory.dart';
import '../services/local_storage_service.dart';

import 'package:firebase_auth/firebase_auth.dart';
import '../utils/app_exceptions.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _repository = AuthRepository();

  final LocalStorageService _storage = LocalStorageService();

  bool _loading = false;

  bool get loading => _loading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    try {
      setLoading(true);

      await _repository.login(email, password);

      await _storage.saveLoginStatus(true);

      return null;
    } on FirebaseAuthException catch (e) {
      return AppExceptions.getFirebaseAuthError(e.code);
    } finally {
      setLoading(false);
    }
  }

  Future<String?> signup(String email, String password) async {
    try {
      setLoading(true);

      await _repository.signup(email, password);

      return null;
    } on FirebaseAuthException catch (e) {
      return AppExceptions.getFirebaseAuthError(e.code);
    } finally {
      setLoading(false);
    }
  }

  Future<void> logout() async {
    await _repository.logout();

    await _storage.clear();
  }

  Future<bool> isLoggedIn() async {
    return await _storage.getLoginStatus();
  }

  Future<void> forgotPassword(String email) async {
    await _repository.forgotPassword(email);
  }
}
